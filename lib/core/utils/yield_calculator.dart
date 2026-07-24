class YieldCalculator {
  static double calculateYieldPercentage({
    required int rawWeightInGrams,
    required int processedWeightInGrams,
  }) {
    if (rawWeightInGrams <= 0) return 0.0;
    return (processedWeightInGrams / rawWeightInGrams) * 100;
  }

  static int calculateShrinkage({
    required int rawWeightInGrams,
    required int processedWeightInGrams,
  }) {
    return rawWeightInGrams - processedWeightInGrams;
  }
}
