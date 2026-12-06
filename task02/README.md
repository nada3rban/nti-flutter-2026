# تاسك 2: كاشير عم سيد

برنامج كاشير بسيط: المنيو متخزن في `Map<String, int>` (اسم الصنف ← السعر)، والكاشير بيكتب الكمية، والبرنامج بيطلع الفاتورة والباقي مقسّم فكة.

## التشغيل
```
dart run main.dart
```
(لازم تشغّليه من الـ terminal عشان يقبل إدخال من الكيبورد.)

## اللي استخدمته
- `Map<String, int>` كجدول بحث (الصنف ← السعر) واللف عليه بـ `entries`.
- `stdin.readLineSync()` لقراءة الكمية.
- `int.tryParse(...) ?? 0`: لو الكاشير كتب حروف، `tryParse` بترجّع `null` و`??` بتحوّلها لصفر، فالبرنامج ما بيضربش.
- `List<String>` فيها الأصناف اللي كميتها أكبر من صفر بس.
- خصم 10% لو الإجمالي أكبر من 200 (بيتقرّب لأقل جنيه عشان نفضل بأرقام صحيحة).
- `~/` للقسمة من غير كسور، و`%` لباقي القسمة، عشان أقسّم الباقي لأوراق 50 و10 و5 وجنيهات.

## البونص
بيطبع اسم أغلى صنف اتطلب (بالسعر للواحدة) في آخر الفاتورة.

## مثال على الناتج
```
Koshary large (40 EGP) - qty? 3
Rice pudding (20 EGP) - qty? abc
Pepsi (15 EGP) - qty? 2
Hummus extra (5 EGP) - qty? 1
----- RECEIPT -----
Items: [Koshary large x3, Pepsi x2, Hummus extra x1]
Total: 155 EGP
Customer paid: 200
Paid: 200 -> Change: 45
Change in notes: 50 x 0, 10 x 4, 5 x 1, 1 x 0
Most expensive item ordered: Koshary large (40 EGP)
```
