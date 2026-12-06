void main() {
  List<String> scans = ['ali', 'mona', 'ali', 'omar', 'sara', 'mona', 'ghost'];
  List<String> registered = ['ali', 'mona', 'omar', 'sara', 'hassan'];

  // Set مفيهاش تكرار
  Set<String> present = scans.toSet();
  print('Scans: ${scans.length} | Real attendance: ${present.length}');

  // المزوّغ: عمل سكان وهو مش مسجل
  final notRegistered = present.where((n) => !registered.contains(n)).toSet();
  print('Not registered: $notRegistered');

  // الغايبين: مسجلين بس مش موجودين في present
  final absent = registered.where((n) => !present.contains(n)).toList();
  print('Absent: $absent');

  print('All names longer than 2 letters? '
      '${present.every((n) => n.length > 2)}');
  print("Anyone starts with 's'? "
      "${present.any((n) => n.startsWith('s'))}");

  // بونص: نسبة الحضور = الحاضرين المسجلين ÷ المسجلين × 100
  final presentRegistered =
      present.where((n) => registered.contains(n)).length;
  final percent = presentRegistered / registered.length * 100;
  print('Attendance rate: ${percent.toStringAsFixed(1)}%');
}
