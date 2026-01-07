
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:belajarbloc_app/events/persegipanjang_event.dart';
import 'package:belajarbloc_app/state/persegipanjang_state.dart';

class PersegiPanjangBloc extends Bloc<PersegiPanjangEvent, PersegiPanjangState> {
  PersegiPanjangBloc() : super(PersegiPanjangState(hasil: 0)) {
    on<Keliling>((event, emit) {
      final hasil = 2 * event.panjang + 2 * event.lebar;
      emit(PersegiPanjangState(hasil: hasil));
    });

    on<Luas>((event, emit) {
      final hasil = event.panjang * event.lebar;
      emit(PersegiPanjangState(hasil: hasil));
    });

    on<Reset>((event, emit) {
      emit(PersegiPanjangState(hasil: 0));
    });
  }
}
