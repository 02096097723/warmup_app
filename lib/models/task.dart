/// ໂມເດນຂໍ້ມູນງ່າຍໆ ສຳລັບລາຍການໜຶ່ງ.
class Task {
  Task({required this.title, this.isDone = false});

  final String title;
  final bool isDone;

  /// ຄືນ Task ໃໝ່ ທີ່ສະຖານະປ່ຽນແລ້ວ.
  Task copyWith({bool? isDone}) =>
      Task(title: title, isDone: isDone ?? this.isDone);
}
