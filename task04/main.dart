// تقدير بـ if / else if (دقيق على الحدود 85 و 75 و 65 و 50)
String gradeIf(int grade) {
  if (grade >= 85) {
    return 'Excellent';
  } else if (grade >= 75) {
    return 'Very good';
  } else if (grade >= 65) {
    return 'Good';
  } else if (grade >= 50) {
    return 'Pass';
  } else {
    return 'Fail';
  }
}

// نفس التقدير بـ switch على grade ~/ 10
// تنبيه: الحدود 85 و 75 و 65 مش من مضاعفات 10، فالـ switch هنا تقريبي (شوفي الـ README)
String gradeSwitch(int grade) {
  switch (grade ~/ 10) {
    case 10:
    case 9:
      return 'Excellent';
    case 8:
    case 7:
      return 'Very good';
    case 6:
      return 'Good';
    case 5:
      return 'Pass';
    default:
      return 'Fail';
  }
}

void main() {
  List<String> names = ['Alice', 'Bob', 'Charlie', 'Dina', 'Essam'];
  List<int> grades = [85, 92, 41, 74, 63];

  // 1) ليستتين -> Map
  final Map<String, int> original = Map.fromIterables(names, grades);

  // 2) +5 رأفة بـ map() من غير ما نغيّر الأصل، وماتعديش 100
  final Map<String, int> bonus = original.map(
    (name, grade) => MapEntry(name, grade + 5 > 100 ? 100 : grade + 5),
  );
  print('After bonus: $bonus');

  // 3) التقدير بـ if / else if
  final gradesIf =
      bonus.entries.map((e) => '${e.key}: ${gradeIf(e.value)}').join(' | ');
  print(gradesIf);

  // 4) التقدير بـ switch
  final gradesSwitch =
      bonus.entries.map((e) => '${e.key}: ${gradeSwitch(e.value)}').join(' | ');
  print('(switch) $gradesSwitch');

  // 5) Map -> List<MapEntry> ومرتبة تنازلي، وأول 3
  final List<MapEntry<String, int>> sorted = bonus.entries.toList();
  sorted.sort((a, b) => b.value.compareTo(a.value));
  final top3 = [
    for (var i = 0; i < 3; i++) '${i + 1}) ${sorted[i].key} ${sorted[i].value}'
  ].join('  ');
  print('Top 3: $top3');

  // 6) كشف التكريم: نسخة من الـ Map من غير الراسبين
  final Map<String, int> honor = Map.from(bonus);
  honor.removeWhere((name, grade) => grade < 50);
  print('Honor list: $honor');

  // بونص: رجّع الليستة المترتبة لـ Map بـ collection for
  final Map<String, int> sortedMap = {for (var e in sorted) e.key: e.value};
  print('Sorted map: $sortedMap');
}
