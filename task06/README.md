# تاسك 6: صيّاد الباجز

## الكود الأصلي (اللي فيه الأخطاء)
```dart
void main() {
  var prices = [50, 30, 20]
  var total = 0;
  for (int i = 1; i < prices.length; i++) {
    total += prices[i];
  }
  print('Total: $total');          // expected 100

  var count = 5;
  count = 'five';

  print(prices[3]);

  String? coupon;
  print(coupon.length);

  double avg = total / prices.length;
  if (avg > 30 || avg < 40) print('medium price');
}
```

## جدول الأخطاء
(أرقام السطور حسب الكود الأصلي فوق، السطر الأول `void main() {` هو 1.)

| السطر | الغلطة | نوعها | التصليح |
|---|---|---|---|
| 2 | ناقص `;` في آخر `var prices = [50, 30, 20]` | Syntax error | إضافة `;` |
| 4 | اللوب بتبدأ من `i = 1` فبتتخطى أول عنصر، والـ Total بيطلع 50 بدل 100 | Logical error | نخليها `int i = 0` |
| 10 | `count = 'five'`: `var` اتثبتت على `int` بأول قيمة، فمينفعش نحط String | Compile-time (type) error، الـ editor بيطلّعه قبل التشغيل | نشيل السطر، أو نعرّف `dynamic count` |
| 12 | `prices[3]`: الليستة فيها 3 عناصر فآخر index هو 2 | Runtime error (`RangeError`) | `prices[prices.length - 1]` أو `prices.last` |
| 15 | `coupon.length` و`coupon` ممكن تكون `null` (`String?`) | Compile-time error (null safety) | `coupon?.length` أو `(coupon ?? '').length` |
| 18 | `avg > 30 \|\| avg < 40` شرط "بين رقمين" بس `\|\|` بتخليه صح دايماً حتى لو avg = 5 أو 500 | Logical error | نستخدم `&&` |

ملحوظة: Dart بتكتشف أخطاء الـ syntax والنوع والـ null safety قبل التشغيل (في الـ editor)، أما الـ runtime error فبيظهر وإحنا شغالين، والـ logical error محدش بيقولنا عليه، ولازم نختبر النتيجة بنفسنا.

## تصليح `coupon` بطريقتين
```dart
print(coupon?.length);          // ?. : بيرجّع null بدل ما يضرب
print((coupon ?? '').length);   // ?? : لو null بيستخدم '' فالطول 0
```

## سطر `count = 'five'`
- **إيه اللي يخليه يشتغل من غير ما أشيله؟** إني أعرّف `dynamic count = 5;` بدل `var`. الـ `dynamic` بتقبل أي نوع في أي وقت، فـ `count = 'five'` مش هتطلع إيرور.
- **ليه غالباً فكرة وحشة؟** لأن `dynamic` بتلغي فحص الأنواع. الأخطاء اللي كان الـ editor بيمسكها قبل التشغيل بتتحول لأخطاء بتظهر وقت التشغيل بس، وكمان الـ editor مبيبقاش يساعدنا (autocomplete وتحذيرات). الأفضل نستخدم نوع واضح زي `int count = 5;`.

## الناتج بعد التصليح
```
Total: 100
five
20
null
0
medium price
```
