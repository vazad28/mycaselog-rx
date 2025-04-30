extension ListExtX on List<String>? {
  bool containsStringIgnoreCase(String? queryString) {
    final input = this;

    if (input == null || queryString == null || queryString.isEmpty) {
      return false;
    }
    final lowerCaseList =
        input.map((e) => e.toLowerCase().trim()).toSet().toList();
    final contains = lowerCaseList.contains(queryString.trim().toLowerCase());

    return contains;
  }

  bool containsListIgnoreCase(List<String> queryStringList) {
    final input = this;
    if (input == null) return false;
    final lowerCaseList = input.map((e) => e.toLowerCase().trim()).toList();
    final lowerCaseQueryStringList =
        queryStringList.map((e) => e.toLowerCase().trim()).toSet().toList();

    return lowerCaseList.toSet().containsAll(lowerCaseQueryStringList);
  }
}
