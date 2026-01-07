
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:belajarbloc_app/bloc/persegipanjang_bloc.dart';
import 'package:belajarbloc_app/events/persegipanjang_event.dart';
import 'package:belajarbloc_app/state/persegipanjang_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PersegiPanjangPage extends StatelessWidget {
  PersegiPanjangPage({super.key});

  final panjangc = TextEditingController();
  final lebarc = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Persegi Panjang"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Hitung Luas & Keliling Persegi Panjang",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.teal),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                    child: TextField(
                  controller: panjangc,
                  decoration: const InputDecoration(
                    labelText: "Panjang (cm)",
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                )),
                const SizedBox(width: 10),
                Expanded(
                    child: TextField(
                  controller: lebarc,
                  decoration: const InputDecoration(
                    labelText: "Lebar (cm)",
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                )),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                    child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () {
                          context.read<PersegiPanjangBloc>().add(Keliling(
                              panjang: int.tryParse(panjangc.text) ?? 0,
                              lebar: int.tryParse(lebarc.text) ?? 0));
                        },
                        icon: const Icon(Icons.square_outlined),
                        label: const Text("Keliling"))),
                const SizedBox(width: 10),
                Expanded(
                    child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal.shade400,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () {
                          context.read<PersegiPanjangBloc>().add(Luas(
                              panjang: int.tryParse(panjangc.text) ?? 0,
                              lebar: int.tryParse(lebarc.text) ?? 0));
                        },
                        icon: const Icon(Icons.calculate_outlined),
                        label: const Text("Luas"))),
              ],
            ),
            const SizedBox(height: 30),
            Center(
              child: BlocBuilder<PersegiPanjangBloc, PersegiPanjangState>(
                builder: (context, state) {
                  return Column(
                    children: [
                      const Text("Hasil Perhitungan:",
                          style: TextStyle(fontSize: 16)),
                      const SizedBox(height: 10),
                      Text(
                        '${state.hasil}',
                        style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal),
                      ),
                    ],
                  );
                },
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ElevatedButton.icon(
            onPressed: () {
              panjangc.clear();
              lebarc.clear();
              context.read<PersegiPanjangBloc>().add(Reset());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade300,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            icon: const Icon(Icons.refresh),
            label: const Text("Reset"),
          ),
        ),
      ),
    );
  }
}
