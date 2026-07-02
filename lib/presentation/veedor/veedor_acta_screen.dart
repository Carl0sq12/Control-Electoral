import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/core/utils/gps_helper.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/entities/organizacion_politica.dart';
import 'package:control_electoral/providers/actas_provider.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/organizaciones_provider.dart';
import 'package:control_electoral/providers/providers.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/presentation/shared/widgets/blocking_alert.dart';

class VeedorActaScreen extends ConsumerStatefulWidget {
  final String mesaId;
  final String tipo;
  const VeedorActaScreen({super.key, required this.mesaId, required this.tipo});

  @override
  ConsumerState<VeedorActaScreen> createState() => _VeedorActaScreenState();
}

class _VeedorActaScreenState extends ConsumerState<VeedorActaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _sufragantesCtrl = TextEditingController();
  final _nulosCtrl = TextEditingController();
  final _blancosCtrl = TextEditingController();
  final Map<String, TextEditingController> _votosControllers = {};

  File? _fotoFile;
  bool _isLoading = false;
  bool _validandoFoto = false;
  String? _errorFoto;
  double? _latitud;
  double? _longitud;
  String _totalCalculado = '0';
  Acta? _actaExistente;
  bool _modoEdicion = false;

  TipoActa get _tipoActa =>
      widget.tipo == 'alcalde' ? TipoActa.alcalde : TipoActa.prefecto;

  @override
  void initState() {
    super.initState();
    _sufragantesCtrl.addListener(_recalcularTotal);
    _nulosCtrl.addListener(_recalcularTotal);
    _blancosCtrl.addListener(_recalcularTotal);
    _cargarActaExistente();
  }

  Future<void> _cargarActaExistente() async {
    final repo = ref.read(actasRepositoryProvider);
    final acta = await repo.getActaByMesaTipo(widget.mesaId, _tipoActa);
    if (acta != null && mounted) {
      setState(() {
        _actaExistente = acta;
        _modoEdicion = true;
        _sufragantesCtrl.text = acta.totalSufragantes.toString();
        _nulosCtrl.text = acta.votosNulos.toString();
        _blancosCtrl.text = acta.votosBlancos.toString();
        _latitud = acta.latitud;
        _longitud = acta.longitud;
      });
    }
  }

  void _recalcularTotal() {
    final nulos = int.tryParse(_nulosCtrl.text) ?? 0;
    final blancos = int.tryParse(_blancosCtrl.text) ?? 0;
    int candidatos = 0;
    for (final ctrl in _votosControllers.values) {
      candidatos += int.tryParse(ctrl.text) ?? 0;
    }
    setState(() => _totalCalculado = (nulos + blancos + candidatos).toString());
  }

  void _initControllers(List<OrganizacionPolitica> orgs) {
    if (_votosControllers.isNotEmpty) return;
    for (final org in orgs) {
      final ctrl = TextEditingController();
      // Si hay acta existente, precargar votos
      if (_actaExistente != null) {
        final voto = _actaExistente!.votosDetalle
            .where((v) => v.organizacionId == org.id)
            .firstOrNull;
        ctrl.text = voto?.votos.toString() ?? '0';
      } else {
        ctrl.text = '0';
      }
      ctrl.addListener(_recalcularTotal);
      _votosControllers[org.id] = ctrl;
    }
    _recalcularTotal();
  }

  Future<void> _tomarFoto() async {
    final cameras = await availableCameras();
    if (!mounted) return;
    final foto = await Navigator.push<File>(
      context,
      MaterialPageRoute(
        builder: (_) => _CameraScreen(cameras: cameras),
      ),
    );
    if (foto == null) return;

    setState(() {
      _validandoFoto = true;
      _errorFoto = null;
    });

    // Validar nitidez
    final bytes = await foto.readAsBytes();
    final nitidezUC = ref.read(validarNitidezUseCaseProvider);
    final result = await nitidezUC(bytes);

    if (!mounted) return;

    if (!result.esNitida) {
      setState(() {
        _validandoFoto = false;
        _errorFoto = result.failure?.message ?? 'Foto borrosa';
        _fotoFile = null;
      });
      await BlockingAlert.show(
        context,
        title: 'Foto rechazada',
        message: result.failure?.message ??
            'La foto está borrosa. Tómala nuevamente con buena iluminación '
                'y sin mover el dispositivo.',
        icon: Icons.image_not_supported_outlined,
        confirmLabel: 'Reintentar',
        onConfirm: _tomarFoto,
      );
      return;
    }

    // Obtener GPS al mismo tiempo que se toma la foto
    try {
      final pos = await GpsHelper.getCurrentPosition();
      setState(() {
        _latitud = pos.latitude;
        _longitud = pos.longitude;
      });
    } on LocationPermissionDeniedException {
      setState(() {
        _validandoFoto = false;
        _fotoFile = null;
        _errorFoto = null;
      });
      if (!mounted) return;
      await BlockingAlert.show(
        context,
        title: 'Permiso de ubicación requerido',
        message: 'No puedes registrar el acta sin otorgar el permiso de GPS. '
            'Actívalo en la configuración de la aplicación para continuar.',
        icon: Icons.location_off_outlined,
        confirmLabel: 'Cerrar',
        secondaryLabel: 'Abrir configuración',
        onSecondary: () => GpsHelper.openSettings(),
      );
      return;
    } on LocationException catch (e) {
      setState(() {
        _validandoFoto = false;
        _fotoFile = null;
        _errorFoto = null;
      });
      if (!mounted) return;
      await BlockingAlert.show(
        context,
        title: 'GPS desactivado',
        message:
            '${e.message} No es posible continuar sin activar la ubicación.',
        icon: Icons.location_disabled_outlined,
        confirmLabel: 'Cerrar',
        secondaryLabel: 'Activar GPS',
        onSecondary: () => GpsHelper.openLocationSettings(),
      );
      return;
    } catch (e) {
      setState(() {
        _validandoFoto = false;
        _fotoFile = null;
        _errorFoto = null;
      });
      if (!mounted) return;
      await BlockingAlert.show(
        context,
        title: 'Error de ubicación',
        message: 'No se pudo obtener tu ubicación: $e',
        icon: Icons.error_outline,
      );
      return;
    }

    setState(() {
      _fotoFile = foto;
      _validandoFoto = false;
    });
  }

  Future<void> _guardar(List<OrganizacionPolitica> orgs) async {
    if (!_formKey.currentState!.validate()) return;

    if (_fotoFile == null && !_modoEdicion) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes fotografiar el acta antes de guardar'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    final sufragantes = int.tryParse(_sufragantesCtrl.text) ?? 0;
    final nulos = int.tryParse(_nulosCtrl.text) ?? 0;
    final blancos = int.tryParse(_blancosCtrl.text) ?? 0;

    final votosDetalle = orgs.map((org) {
      final votos = int.tryParse(_votosControllers[org.id]?.text ?? '0') ?? 0;
      return VotoOrganizacion(
        organizacionId: org.id,
        nombreOrganizacion: org.nombre,
        votos: votos,
      );
    }).toList();

    // Validar con use case
    final validador = ref.read(validarVotosUseCaseProvider);
    final error = validador(
      totalSufragantes: sufragantes,
      votosNulos: nulos,
      votosBlancos: blancos,
      votosDetalle: votosDetalle,
    );

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(error.message), backgroundColor: AppTheme.errorColor),
      );
      return;
    }

    setState(() => _isLoading = true);

    final user = ref.read(currentUserProvider);

    if (_modoEdicion && _actaExistente != null) {
      // MODO EDICIÓN
      final actaActualizada = Acta(
        id: _actaExistente!.id,
        mesaId: widget.mesaId,
        tipo: _tipoActa,
        totalSufragantes: sufragantes,
        votosNulos: nulos,
        votosBlancos: blancos,
        votosDetalle: votosDetalle,
        fotoFileId: _actaExistente!.fotoFileId,
        latitud: _latitud ?? _actaExistente!.latitud,
        longitud: _longitud ?? _actaExistente!.longitud,
        registradaPor: user?.id ?? '',
        estado: EstadoActa.corregida,
        syncPendiente: false,
      );
      try {
        final result = await ref.read(actasRepositoryProvider).updateActa(
              actaActualizada,
              nuevaFoto: _fotoFile,
            );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                result.syncPendiente
                    ? 'Corrección guardada localmente. Se sincronizará al recuperar conexión.'
                    : 'Acta corregida exitosamente',
              ),
              backgroundColor: AppTheme.success,
            ),
          );
          ref.invalidate(actasByMesaProvider(widget.mesaId));
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('Error: $e'),
                backgroundColor: AppTheme.errorColor),
          );
        }
      }
    } else {
      // MODO CREACIÓN
      final uc = ref.read(registrarActaUseCaseProvider);
      final result = await uc(
        mesaId: widget.mesaId,
        tipo: _tipoActa,
        totalSufragantes: sufragantes,
        votosNulos: nulos,
        votosBlancos: blancos,
        votosDetalle: votosDetalle,
        fotoFile: _fotoFile!,
        latitud: _latitud ?? 0.0,
        longitud: _longitud ?? 0.0,
        registradaPor: user?.id ?? '',
      );

      if (mounted) {
        if (result.failure != null && result.acta?.syncPendiente == false) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(result.failure!.message),
                backgroundColor: AppTheme.errorColor),
          );
        } else {
          final msg = result.acta?.syncPendiente == true
              ? 'Acta guardada localmente. Se sincronizará al recuperar conexión.'
              : 'Acta registrada exitosamente';
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(msg), backgroundColor: AppTheme.success),
          );
          ref.invalidate(actasByMesaProvider(widget.mesaId));
          Navigator.pop(context);
        }
      }
    }

    setState(() => _isLoading = false);
  }

  @override
  void dispose() {
    _sufragantesCtrl.dispose();
    _nulosCtrl.dispose();
    _blancosCtrl.dispose();
    for (final c in _votosControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final orgAsync = ref.watch(organizacionesProvider);
    final titulo =
        _tipoActa == TipoActa.alcalde ? 'Acta Alcalde' : 'Acta Prefecto';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.veedorColor,
        title: Text(_modoEdicion ? 'Corregir $titulo' : 'Registrar $titulo'),
      ),
      body: orgAsync.when(
        loading: () => const LoadingScreen(),
        error: (e, _) => ErrorView(
          message: e.toString(),
          onRetry: () => ref.invalidate(organizacionesProvider),
        ),
        data: (orgs) {
          _initControllers(orgs);
          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_modoEdicion)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.warning.withValues(alpha: 0.1),
                      border: Border.all(color: AppTheme.warning),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(children: [
                      Icon(Icons.edit, color: AppTheme.warning, size: 18),
                      Gap(8),
                      Expanded(
                          child: Text(
                              'Modo corrección — el acta ya fue registrada')),
                    ]),
                  ),

                // ── Total sufragantes ──────────────────────────────────
                const _SectionTitle('Totales'),
                const Gap(8),
                _CampoVotos(
                  label: 'Total de sufragantes',
                  controller: _sufragantesCtrl,
                  icon: Icons.people_outline,
                ),
                const Gap(10),
                _CampoVotos(
                  label: 'Votos nulos',
                  controller: _nulosCtrl,
                  icon: Icons.cancel_outlined,
                ),
                const Gap(10),
                _CampoVotos(
                  label: 'Votos en blanco',
                  controller: _blancosCtrl,
                  icon: Icons.check_box_outline_blank,
                ),
                const Gap(20),

                // ── Votos por organización ─────────────────────────────
                _SectionTitle(
                  _tipoActa == TipoActa.alcalde
                      ? 'Votos por candidato a Alcalde'
                      : 'Votos por candidato a Prefecto',
                ),
                const Gap(8),
                ...orgs.map((org) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _CampoVotosOrg(
                        org: org,
                        tipo: _tipoActa,
                        controller: _votosControllers[org.id]!,
                      ),
                    )),
                const Gap(12),

                // ── Indicador de total calculado ───────────────────────
                _TotalIndicador(
                  totalCalculado: _totalCalculado,
                  totalSufragantes: _sufragantesCtrl.text,
                ),
                const Gap(20),

                // ── Foto del acta ──────────────────────────────────────
                const _SectionTitle('Foto del acta'),
                const Gap(8),
                _FotoWidget(
                  fotoFile: _fotoFile,
                  validando: _validandoFoto,
                  error: _errorFoto,
                  tieneActaConFoto:
                      _modoEdicion && _actaExistente?.tieneFoto == true,
                  latitud: _latitud,
                  longitud: _longitud,
                  onTomarFoto: _tomarFoto,
                ),
                const Gap(32),

                // ── Botón guardar ──────────────────────────────────────
                ElevatedButton.icon(
                  onPressed: _isLoading ? null : () => _guardar(orgs),
                  icon: _isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(
                      _modoEdicion ? 'Guardar corrección' : 'Registrar acta'),
                ),
                const Gap(24),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ── Widgets auxiliares ────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);
  @override
  Widget build(BuildContext context) => Text(
        text,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.bold, color: AppTheme.primary),
      );
}

class _CampoVotos extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  const _CampoVotos(
      {required this.label, required this.controller, required this.icon});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(5),
      ],
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
      ),
      validator: (v) {
        if (v == null || v.isEmpty) return 'Requerido';
        final n = int.tryParse(v);
        if (n == null || n < 0) return 'Número válido ≥ 0';
        return null;
      },
    );
  }
}

class _CampoVotosOrg extends StatelessWidget {
  final OrganizacionPolitica org;
  final TipoActa tipo;
  final TextEditingController controller;
  const _CampoVotosOrg(
      {required this.org, required this.tipo, required this.controller});

  @override
  Widget build(BuildContext context) {
    final candidato =
        tipo == TipoActa.alcalde ? org.candidatoAlcalde : org.candidatoPrefecto;
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(5),
      ],
      decoration: InputDecoration(
        labelText: 'Lista ${org.numeroLista} — ${org.nombre}',
        helperText: candidato.isNotEmpty ? 'Candidato: $candidato' : null,
        prefixIcon: const Icon(Icons.how_to_vote_outlined),
      ),
      validator: (v) {
        if (v == null || v.isEmpty) return 'Requerido';
        final n = int.tryParse(v);
        if (n == null || n < 0) return 'Número válido ≥ 0';
        return null;
      },
    );
  }
}

class _TotalIndicador extends StatelessWidget {
  final String totalCalculado;
  final String totalSufragantes;
  const _TotalIndicador(
      {required this.totalCalculado, required this.totalSufragantes});

  @override
  Widget build(BuildContext context) {
    final calc = int.tryParse(totalCalculado) ?? 0;
    final sufr = int.tryParse(totalSufragantes) ?? 0;
    final ok = sufr > 0 && calc <= sufr;
    final color = calc == 0
        ? Colors.grey
        : ok
            ? AppTheme.success
            : AppTheme.errorColor;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(children: [
        Icon(ok && calc > 0 ? Icons.check_circle : Icons.info_outline,
            color: color),
        const Gap(10),
        Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Total calculado: $totalCalculado',
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: color, fontSize: 15)),
            if (sufr > 0)
              Text('Sufragantes: $sufr — Diferencia: ${sufr - calc}',
                  style: TextStyle(color: color, fontSize: 12)),
          ]),
        ),
      ]),
    );
  }
}

class _FotoWidget extends StatelessWidget {
  final File? fotoFile;
  final bool validando;
  final String? error;
  final bool tieneActaConFoto;
  final double? latitud;
  final double? longitud;
  final VoidCallback onTomarFoto;

  const _FotoWidget({
    required this.fotoFile,
    required this.validando,
    required this.error,
    required this.tieneActaConFoto,
    required this.latitud,
    required this.longitud,
    required this.onTomarFoto,
  });

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (validando)
        const Center(
            child: Column(children: [
          CircularProgressIndicator(),
          Gap(8),
          Text('Validando nitidez de la foto...'),
        ]))
      else if (fotoFile != null) ...[
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.file(fotoFile!,
              height: 200, width: double.infinity, fit: BoxFit.cover),
        ),
        const Gap(8),
        if (latitud != null && longitud != null)
          Row(children: [
            const Icon(Icons.location_on, size: 14, color: AppTheme.success),
            const Gap(4),
            Text(
              'GPS: ${latitud!.toStringAsFixed(5)}, ${longitud!.toStringAsFixed(5)}',
              style: const TextStyle(fontSize: 11, color: AppTheme.success),
            ),
          ]),
        TextButton.icon(
          onPressed: onTomarFoto,
          icon: const Icon(Icons.camera_alt_outlined),
          label: const Text('Tomar otra foto'),
        ),
      ] else if (error != null) ...[
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.errorColor.withValues(alpha: 0.08),
            border: Border.all(color: AppTheme.errorColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(children: [
            const Icon(Icons.warning_amber, color: AppTheme.errorColor),
            const Gap(8),
            Expanded(
                child: Text(error!,
                    style: const TextStyle(color: AppTheme.errorColor))),
          ]),
        ),
        const Gap(8),
        OutlinedButton.icon(
          onPressed: onTomarFoto,
          icon: const Icon(Icons.camera_alt_outlined),
          label: const Text('Tomar foto nuevamente'),
        ),
      ] else ...[
        if (tieneActaConFoto)
          const Text('El acta ya tiene una foto. Puedes reemplazarla.',
              style: TextStyle(color: Colors.grey)),
        const Gap(8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: onTomarFoto,
            icon: const Icon(Icons.camera_alt_outlined),
            label:
                Text(tieneActaConFoto ? 'Reemplazar foto' : 'Fotografiar acta'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ],
    ]);
  }
}

// ── Pantalla de cámara ────────────────────────────────────────────────────

class _CameraScreen extends StatefulWidget {
  final List<CameraDescription> cameras;
  const _CameraScreen({required this.cameras});

  @override
  State<_CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<_CameraScreen> {
  late CameraController _controller;
  bool _ready = false;
  bool _taking = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    _controller = CameraController(
      widget.cameras.first,
      ResolutionPreset.medium,
      enableAudio: false,
    );
    await _controller.initialize();
    if (mounted) setState(() => _ready = true);
  }

  Future<void> _capturar() async {
    if (!_controller.value.isInitialized || _taking) return;
    setState(() => _taking = true);
    final xfile = await _controller.takePicture();
    if (mounted) Navigator.pop(context, File(xfile.path));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Fotografiar acta',
            style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _ready
          ? Stack(children: [
              Center(child: CameraPreview(_controller)),
              Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: Center(
                  child: GestureDetector(
                    onTap: _capturar,
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        border:
                            Border.all(color: Colors.grey.shade400, width: 4),
                      ),
                      child: _taking
                          ? const Padding(
                              padding: EdgeInsets.all(16),
                              child: CircularProgressIndicator(strokeWidth: 3),
                            )
                          : const Icon(Icons.camera_alt,
                              size: 32, color: Colors.black87),
                    ),
                  ),
                ),
              ),
              const Positioned(
                top: 16,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    'Asegúrate de que el acta sea legible y esté bien iluminada',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ])
          : const Center(child: CircularProgressIndicator(color: Colors.white)),
    );
  }
}
