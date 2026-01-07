abstract class PersegiPanjangEvent {}

class Luas extends PersegiPanjangEvent {
  final int panjang;
  final int lebar;

  Luas({required this.panjang, required this.lebar});
}

class Keliling extends PersegiPanjangEvent {
  final int panjang;
  final int lebar;

  Keliling({required this.panjang, required this.lebar});
}

class Reset extends PersegiPanjangEvent {}
