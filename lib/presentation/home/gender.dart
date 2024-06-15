enum Gender {
  man('MALE', '남성'), woman('FEMALE', '여성');

  const Gender(this.en, this.ko);

  final String en;
  final String ko;
}