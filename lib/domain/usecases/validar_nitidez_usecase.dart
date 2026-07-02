import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/core/utils/image_sharpness.dart';

// Parámetros para pasar al Isolate (no se pueden pasar objetos complejos)
class _SharpnessParams {
  final Uint8List imageBytes;
  final SendPort sendPort;
  final double threshold;
  const _SharpnessParams(this.imageBytes, this.sendPort, this.threshold);
}

// Función que corre en el Isolate separado. NO usa AppConstants ni dotenv
// porque no están inicializados en el Isolate — el threshold se pasa como parámetro.
void _analizarNitidez(_SharpnessParams params) {
  try {
    final metrics = ImageSharpnessValidator.analyze(
      params.imageBytes,
      threshold: params.threshold,
    );
    params.sendPort.send(metrics.toMap());
  } catch (e) {
    params.sendPort.send(
      ImageSharpnessMetrics.undecoded(
        threshold: params.threshold,
        reason: 'Error inesperado al analizar la imagen: $e',
      ).toMap(),
    );
  }
}

class ValidarNitidezUseCase {
  static const _timeout = Duration(seconds: 12);

  Future<({bool esNitida, Failure? failure, double varianza})> call(
    Uint8List imageBytes,
  ) async {
    final threshold = AppConstants.sharpnessThreshold;
    final receivePort = ReceivePort();
    Isolate? isolate;

    try {
      isolate = await Isolate.spawn(
        _analizarNitidez,
        _SharpnessParams(imageBytes, receivePort.sendPort, threshold),
        onError: receivePort.sendPort,
        onExit: receivePort.sendPort,
      );

      final dynamic message = await receivePort.first.timeout(
        _timeout,
        onTimeout: () => null,
      );

      if (message == null) {
        return (
          esNitida: false,
          failure: const ImageFailure(
            'La validación de la foto tardó demasiado. Inténtalo de nuevo.',
          ),
          varianza: -1.0,
        );
      }

      if (message is! Map) {
        // Llegó un error del propio Isolate (onError manda una lista
        // [mensaje, stackTrace]) en vez del mapa de métricas esperado.
        return (
          esNitida: false,
          failure: const ImageFailure(
            'No se pudo analizar la foto. Inténtalo de nuevo.',
          ),
          varianza: -1.0,
        );
      }

      final metrics =
          ImageSharpnessMetrics.fromMap(message as Map<Object?, Object?>);

      if (!metrics.decoded) {
        return (
          esNitida: false,
          failure: ImageFailure(
              metrics.rejectionReason ?? 'No se pudo decodificar la imagen.'),
          varianza: metrics.variance,
        );
      }

      if (!metrics.isAcceptable) {
        return (
          esNitida: false,
          failure: BlurryImageFailure(metrics.rejectionReason ??
              'La foto no cumple la validación de nitidez.'),
          varianza: metrics.variance,
        );
      }

      return (esNitida: true, failure: null, varianza: metrics.variance);
    } finally {
      receivePort.close();
      isolate?.kill(priority: Isolate.immediate);
    }
  }
}
