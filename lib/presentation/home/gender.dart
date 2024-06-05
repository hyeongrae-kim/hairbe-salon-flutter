enum Gender {
  man('MAN', '남성'), woman('WOMAN', '여성');

  const Gender(this.en, this.ko);

  final String en;
  final String ko;
}