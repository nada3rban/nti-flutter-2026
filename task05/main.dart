import 'dart:io';

// الرصيد وكشف العمليات برا الـ functions (ده بالظبط اللي هيبقى مشكلة بعدين)
double balance = 1000;
final List<String> history = [];
int failedWithdrawals = 0;

void deposit(double amount) {
  if (amount <= 0) {
    print('X Amount must be greater than zero');
    return;
  }
  balance += amount;
  history.add('Deposit $amount');
  print('OK Deposited $amount. Balance: $balance');
}

bool withdraw(double amount) {
  if (amount <= 0) {
    print('X Amount must be greater than zero');
    return false;
  }
  if (amount > balance) {
    print('X Insufficient balance. Your balance is $balance');
    return false;
  }
  balance -= amount;
  history.add('Withdraw $amount');
  print('OK Withdrew $amount. Balance: $balance');
  return true;
}

// رسوم 1% على التحويل بس
double fee(double amount) => amount * 0.01;

void transfer({
  required String toAccount,
  required double amount,
  String? note,
}) {
  if (amount <= 0) {
    print('X Amount must be greater than zero');
    return;
  }
  final charge = fee(amount);
  if (amount + charge > balance) {
    print('X Insufficient balance. Your balance is $balance');
    return;
  }
  balance -= amount + charge;
  history.add('Transfer $amount to $toAccount (fee $charge)');

  var message = 'OK Transferred $amount to $toAccount (fee $charge)';
  if (note != null && note.isNotEmpty) {
    message += ' - note: $note'; // الـ note اختياري، بتتطبع لو موجودة بس
  }
  print(message);
}

// بتقرا مبلغ من المستخدم، ولو كتب حروف بترجّع null
double? readAmount() {
  stdout.write('Amount: ');
  final input = stdin.readLineSync()?.trim() ?? '';
  try {
    return double.parse(input);
  } catch (e) {
    print('X Please enter a number');
    return null;
  }
}

void main() {
  int choice;
  do {
    print('1) Deposit  2) Withdraw  3) Transfer  4) Balance  5) History  0) Exit');
    stdout.write('> ');
    choice = int.tryParse(stdin.readLineSync()?.trim() ?? '') ?? -1;

    switch (choice) {
      case 1:
        {
          final amount = readAmount();
          if (amount != null) deposit(amount);
          break;
        }
      case 2:
        {
          final amount = readAmount();
          if (amount != null) {
            if (withdraw(amount)) {
              failedWithdrawals = 0;
            } else {
              failedWithdrawals++;
              // بونص: بعد 3 محاولات فاشلة ورا بعض الماكينة تبلع الكارت
              if (failedWithdrawals >= 3) {
                print('X 3 failed attempts. Card swallowed!');
                exit(0);
              }
            }
          }
          break;
        }
      case 3:
        {
          stdout.write('To account: ');
          final to = stdin.readLineSync()?.trim() ?? '';
          if (to.isEmpty) {
            print('X Account number is required');
            break;
          }
          final amount = readAmount();
          if (amount == null) break;
          stdout.write('Note (optional): ');
          final noteInput = stdin.readLineSync()?.trim();
          transfer(
            toAccount: to,
            amount: amount,
            note: (noteInput == null || noteInput.isEmpty) ? null : noteInput,
          );
          break;
        }
      case 4:
        print('Balance: $balance');
        break;
      case 5:
        if (history.isEmpty) {
          print('No transactions yet');
        } else {
          print(history);
        }
        break;
      case 0:
        print('Bye 👋');
        break;
      default:
        print('X Invalid choice');
    }
  } while (choice != 0);
}
