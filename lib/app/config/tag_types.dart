enum DocumentTagType {
  template('Template'),
  memorandum('Memorandum'),
  regionOfficeOrder('Region Office Order'),
  centralOfficeOrder('Central Office Order');

  final String displayName;
  const DocumentTagType(this.displayName);

  // Utility method to get a list of all display names
  static List<String> get allTags =>
      DocumentTagType.values.map((tag) => tag.displayName).toList();

  // Convert string to enum value
  static DocumentTagType fromString(String value) {
    return DocumentTagType.values.firstWhere(
      (element) => element.displayName == value,
      orElse: () => DocumentTagType.template,
    );
  }
}
