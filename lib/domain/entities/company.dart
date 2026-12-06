// Entités du domaine - aucune dépendance Flutter.

class Company {
  final String id, name;
  final int accounts, capacity, completion, certificates;
  final bool active;
  final List<String> courses;
  final String contractStatus;
  const Company(
    this.id,
    this.name,
    this.accounts,
    this.capacity,
    this.completion,
    this.certificates,
    this.courses,
    this.active, {
    this.contractStatus = 'Actif',
  });
}
