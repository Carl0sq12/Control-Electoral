import 'package:control_electoral/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validators.validarCedula', () {
    test('acepta cédulas ecuatorianas válidas', () {
      expect(Validators.validarCedula('1710034065'), isTrue);
      expect(Validators.validarCedula('0926687856'), isTrue);
      expect(Validators.validarCedula(' 1710034065 '), isTrue);
    });

    test('rechaza longitud, caracteres y provincias inválidas', () {
      expect(Validators.validarCedula('171003406'), isFalse);
      expect(Validators.validarCedula('17100340655'), isFalse);
      expect(Validators.validarCedula('171003406A'), isFalse);
      expect(Validators.validarCedula('0010034065'), isFalse);
      expect(Validators.validarCedula('2510034065'), isFalse);
    });

    test('rechaza tercer dígito inválido y checksum incorrecto', () {
      expect(Validators.validarCedula('1760034065'), isFalse);
      expect(Validators.validarCedula('1710034064'), isFalse);
      expect(Validators.validarCedula('2222222222'), isFalse);
    });
  });

  group('Validators de formularios', () {
    test('cedulaValidator muestra errores específicos', () {
      expect(Validators.cedulaValidator('171003406'),
          'La cédula debe tener 10 dígitos');
      expect(Validators.cedulaValidator('17100340655'),
          'La cédula debe tener 10 dígitos');
      expect(Validators.cedulaValidator('171003406A'),
          'La cédula solo debe contener números');
    });

    test('soloLetras rechaza números en nombres', () {
      expect(Validators.soloLetras('Juan Carlos', campo: 'Nombres'), isNull);
      expect(
        Validators.soloLetras('Juan 2', campo: 'Nombres'),
        'Nombres solo debe contener letras',
      );
    });

    test('telefono acepta solo números y longitud razonable', () {
      expect(Validators.telefono('0991234567'), isNull);
      expect(Validators.telefono('099ABC4567'),
          'Teléfono solo debe contener números');
      expect(Validators.telefono('123'),
          'Teléfono debe tener entre 7 y 10 dígitos');
    });
  });
}
