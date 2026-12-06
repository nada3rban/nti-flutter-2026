void main() {
  // 1) كان ناقص ; في آخر السطر
  var prices = [50, 30, 20];
  var total = 0;

  // 2) اللوب كانت بتبدأ من i = 1 فبتتخطى أول عنصر. لازم تبدأ من 0
  for (int i = 0; i < prices.length; i++) {
    total += prices[i];
  }
  print('Total: $total'); // Total: 100

  // 3) count = 'five' كان إيرور لأن var بتثبت على النوع int.
  // بيشتغل لو النوع dynamic (بس ده غالباً فكرة وحشة، شوفي الـ README)
  dynamic count = 5;
  count = 'five';
  print(count);

  // 4) prices[3] كان بيضرب RangeError لأن آخر index في 3 عناصر هو 2
  print(prices[prices.length - 1]); // أو prices.last

  // 5) coupon من نوع String? يعني ممكن null، فمينفعش coupon.length
  String? coupon;
  print(coupon?.length); // الطريقة الأولى: ?. بترجّع null بدل ما تضرب
  print((coupon ?? '').length); // الطريقة التانية: ?? بتديها قيمة بديلة


  // 6) الشرط كان || فبيتحقق دايماً. "بين رقمين" لازم &&
  double avg = total / prices.length;
  if (avg > 30 && avg < 40) print('medium price');
}
