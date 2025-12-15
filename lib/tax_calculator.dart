// lib/tax_calculator.dart

class TaxCalculator {
  // Tasa del IGV (Impuesto General a las Ventas) en Perú (18%)
  static const double igvRate = 0.18; 

  /// Calcula solo el monto total del IGV (18% del subtotal).
  /// Si la lista está vacía, devuelve 0.0.
  double calculateIGV(List<double> prices) {
    if (prices.isEmpty) {
      return 0.0;
    }
    
    // Suma todos los precios (Subtotal)
    double subtotal = prices.reduce((a, b) => a + b);
   
    // Calcula el IGV: Subtotal * 0.18
    return subtotal * igvRate;
  }

  /// Calcula el total final (Subtotal + IGV).
  /// Si la lista está vacía, devuelve 0.0.
  double calculateTotal(List<double> prices) {
    if (prices.isEmpty) {
      return 0.0;
    }
    
    // Suma todos los precios (Subtotal)
    double subtotal = prices.reduce((a, b) => a + b);
    
    // Calcula el Total: Subtotal * (1 + 0.18)
    return subtotal * (1 + igvRate);
  }
}