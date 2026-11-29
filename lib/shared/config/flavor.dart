enum Flavor {
  dev,
  staging,
  prod;

  static Flavor fromString(String value) {
    return Flavor.values.firstWhere(
      (flavor) => flavor.name == value,
      orElse: () => Flavor.dev,
    );
  }

  bool get isDev => this == Flavor.dev;
  bool get isProd => this == Flavor.prod;
}
