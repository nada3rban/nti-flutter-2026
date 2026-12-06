void main() {
  // ثابت لكل الجيم ومعروف قبل ما البرنامج يشتغل
  const monthlyFee = 450;

  // بيتحطوا مرة واحدة بس
  final memberId = 1024;
  final memberName = 'Youssef';

  int age = 24;
  double weight = 80.0;
  double height = 1.78; // بالمتر
  bool isActive = true;

  weight = 78.5; // المشترك خس 😄

  // بوعد إني هحط القيمة بعدين، قبل أول استخدام
  late String coachName;
  coachName = 'Captain Hamada';

  double bmi = weight / (height * height);

  // بونص: تصنيف الـ BMI
  String category;
  if (bmi < 18.5) {
    category = 'Underweight';
  } else if (bmi < 25) {
    category = 'Normal';
  } else {
    category = 'Overweight';
  }

  print('========== GYM CARD ==========');
  print('ID: $memberId | Name: $memberName');
  print('Age: $age | Weight: $weight kg | Height: $height m');
  print('BMI: ${bmi.toStringAsFixed(1)}');
  print('BMI category: $category');
  print('Coach: $coachName');
  print('Active: $isActive | Monthly fee: $monthlyFee EGP');
  print('==============================');
}
