import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TambahPemeriksaanPage extends StatefulWidget {
  final String hewanId;

  const TambahPemeriksaanPage({
    super.key,
    required this.hewanId,
  });

  @override
  State<TambahPemeriksaanPage> createState() =>
      _TambahPemeriksaanPageState();
}

class _TambahPemeriksaanPageState
    extends State<TambahPemeriksaanPage> {
  final supabase = Supabase.instance.client;

  final diagnosaController = TextEditingController();
  final biayaController = TextEditingController();

  bool loading = false;

  Future<void> simpan() async {
    try {
      setState(() {
        loading = true;
      });

      await supabase.from('pemeriksaan').insert({
        'petugas_id': supabase.auth.currentUser!.id,
        'hewan_id': widget.hewanId,
        'diagnosa': diagnosaController.text.trim(),
        'biaya': int.parse(biayaController.text.trim()),
      });

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    diagnosaController.dispose();
    biayaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Pemeriksaan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: diagnosaController,
              decoration: const InputDecoration(
                labelText: 'Diagnosa',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: biayaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Biaya',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: loading ? null : simpan,
                child: loading
                    ? const CircularProgressIndicator()
                    : const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}