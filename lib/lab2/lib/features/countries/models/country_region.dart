enum CountryRegion {
  africa('Africa'),
  americas('Americas'),
  antarctic('Antarctic'),
  asia('Asia'),
  europe('Europe'),
  oceania('Oceania');

  const CountryRegion(this.apiName);

  final String apiName;

  static CountryRegion? fromName(String? name) {
    for (final r in values) {
      if (r.name == name) return r;
    }
    return null;
  }
}
