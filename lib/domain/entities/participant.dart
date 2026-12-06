class Participant {
  final String id, name, companyId, course;
  final String portfolio;
  final int progress;
  final String status;
  final int? score;
  const Participant(
    this.id,
    this.name,
    this.companyId,
    this.course, {
    this.portfolio = 'HSE',
    this.progress = 0,
    this.status = 'Non commencé',
    this.score,
  });
}
