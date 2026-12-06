# تاسك 4: شيت درجات الدفعة

بنتنقل بين أشكال البيانات: ليستتين ← `Map` ← `List<MapEntry>` ← `Map` تاني.

## التشغيل
```
dart run main.dart
```

## الخطوات
1. `Map.fromIterables(names, grades)` بتجمع ليستة الأسامي (المفاتيح) وليستة الدرجات (القيم) في `Map` واحد.
2. `map()` بترجّع `Map` جديد فيه كل درجة +5 رأفة، بحد أقصى 100، والأصلي ما اتغيّرش.
3. التقدير بـ `if / else if`: 85 فأكتر امتياز، 75 جيد جداً، 65 جيد، 50 مقبول، وأقل راسب.
4. نفس التقدير بـ `switch` على `grade ~/ 10`.
5. `entries.toList()` ثم `sort` تنازلي بالدرجة، وطباعة أول 3.
6. نسخة من الـ `Map` + `removeWhere` لحذف الراسبين (أقل من 50) = كشف التكريم.

## أنهي طريقة أوضح: `if / else if` ولا `switch`؟
شايفة إن **`if / else if` أوضح وأدق**. الحدود بتاعتنا (85 و75 و65) مش من مضاعفات 10، فلما بنقسم على 10 في الـ `switch` بنفقد الدقة. مثلاً 80 و84 المفروض "جيد جداً" بس 85 "امتياز"، والـ `switch` على `~/ 10` مش قادر يفرّق بين 80-84 و85-89 (الاتنين رقم 8). فاضطريت أقرّب (7 و8 = جيد جداً)، وده معناه إن 70-74 هتطلع "جيد جداً" بالغلط، وهي المفروض "جيد". فالـ `switch` مناسب لما القيم بتتقسم على أرقام صحيحة، لكن هنا `if / else if` بيعبّر عن الحدود بالظبط.

## الناتج
```
After bonus: {Alice: 90, Bob: 97, Charlie: 46, Dina: 79, Essam: 68}
Alice: Excellent | Bob: Excellent | Charlie: Fail | Dina: Very good | Essam: Good
(switch) Alice: Excellent | Bob: Excellent | Charlie: Fail | Dina: Very good | Essam: Good
Top 3: 1) Bob 97  2) Alice 90  3) Dina 79
Honor list: {Alice: 90, Bob: 97, Dina: 79, Essam: 68}
Sorted map: {Bob: 97, Alice: 90, Dina: 79, Essam: 68, Charlie: 46}
```

## البونص
رجّعت الليستة المترتبة لـ `Map` بـ collection for: `{for (var e in sorted) e.key: e.value}`.
