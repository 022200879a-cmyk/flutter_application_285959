// test/tax_calculator_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_2/tax_calculator.dart'; // <--- Ajusta esta importación

void main() { // <--- El punto de entrada principal para las pruebas
  late TaxCalculator calculator;
 
  // Configuración que se ejecuta antes de cada prueba.
  setUp(() {
    calculator = TaxCalculator(); 
  });
 
  group('TaxCalculator (IGV 18%) Validation', () {
    
    // Precios de ejemplo: 100.0, 250.0, 50.0. Subtotal = 400.0
    final examplePrices = [100.0, 250.0, 50.0];
    final expectedIGV = 72.0;
    final expectedTotal = 472.0;

    test('should calculate IGV correctly for the example list (72.0)', () {
      // Act
      final totalIGV = calculator.calculateIGV(examplePrices);
      // Assert: Usamos closeTo para tolerar la precisión de punto flotante.
      expect(totalIGV, closeTo(expectedIGV, 0.001)); 
    });

    test('should return 0.0 IGV for an empty price list', () {
      // Arrange
      final prices = <double>[];
      // Act
      final totalIGV = calculator.calculateIGV(prices);
      // Assert
      expect(totalIGV, 0.0);
    });

    test('should calculate the final total correctly (Subtotal + IGV) (472.0)', () {
      // Act
      final finalTotal = calculator.calculateTotal(examplePrices);
      // Assert
      expect(finalTotal, closeTo(expectedTotal, 0.001));
    });

    test('should return 0.0 for the final total with an empty price list', () {
      // Arrange
      final prices = <double>[];
      // Act
      final finalTotal = calculator.calculateTotal(prices);
      // Assert
      expect(finalTotal, 0.0);
    });
   
  });
}