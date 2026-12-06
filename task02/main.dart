                                                                                                                                                                                                                                                                                                                                                                                                            import 'dart:io';

void main() {
  // المنيو: اسم الصنف <- السعر
  final Map<String, int> menu = {
    'Koshary large': 40,
    'Rice pudding': 20,
    'Pepsi': 15,
    'Hummus extra': 5,
  };

  final List<String> ordered = []; // الأصناف اللي اتطلبت بس
  int total = 0;
  String? priciestName;
  int priciestPrice = 0;

  for (var item in menu.entries) {
    stdout.write('${item.key} (${item.value} EGP) - qty? ');
    final input = stdin.readLineSync()?.trim() ?? '';
    // لو كتب حروف، tryParse بترجّع null و ?? بتخليها صفر
    final qty = int.tryParse(input) ?? 0;

    if (qty > 0) {
      ordered.add('${item.key} x$qty');
      total += item.value * qty;
      if (item.value > priciestPrice) {
        priciestPrice = item.value;
        priciestName = item.key;
      }
    }
  }

  if (ordered.isEmpty) {
    print('No items ordered.');
    return;
  }

  // خصم 10% لو الإجمالي أكبر من 200 (بنقرّبه لأقل جنيه)
  final discount = total > 200 ? total ~/ 10 : 0;
  final finalTotal = total - discount;

  print('----- RECEIPT -----');
  print('Items: $ordered');
  if (discount > 0) {
    print('Discount (10%): -$discount EGP');
  }
  print('Total: $finalTotal EGP');

  stdout.write('Customer paid: ');
  final paid = int.tryParse(stdin.readLineSync()?.trim() ?? '') ?? 0;

  if (paid < finalTotal) {
    print('Not enough money! Missing ${finalTotal - paid} EGP');
    return;
  }

  final change = paid - finalTotal;
  print('Paid: $paid -> Change: $change');

  // تقسيم الباقي لفكة: ~/ للعدد الصحيح، و % للباقي
  var rest = change;
  final n50 = rest ~/ 50;
  rest = rest % 50;
  final n10 = rest ~/ 10;
  rest = rest % 10;
  final n5 = rest ~/ 5;
  rest = rest % 5;
  final n1 = rest;

  print('Change in notes: 50 x $n50, 10 x $n10, 5 x $n5, 1 x $n1');

  // بونص: أغلى صنف اتطلب
  if (priciestName != null) {
    print('Most expensive item ordered: $priciestName ($priciestPrice EGP)');
  }
}
