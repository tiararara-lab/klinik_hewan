import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TambahHewanPage extends StatefulWidget {
  const TambahHewanPage({super.key});

  @override
  State<TambahHewanPage> createState() => _TambahHewanPageState();
}

class _TambahHewanPageState extends State<TambahHewanPage> {
  final supabase = Supabase.instance.client;

  final namaController = TextEditingController();
  final jenisController = TextEditingController();
  final pemilikController = TextEditingController();

  bool loading = false;

  Future<void> simpan() async {
    try {
      setState(() {
        loading = true;
      });

      await supabase.from('hewan').insert({
        'petugas_id': supabase.auth.currentUser!.id,
        'nama_hewan': namaController.text.trim(),
        'jenis_hewan': jenisController.text.trim(),
        'nama_pemilik': pemilikController.text.trim(),
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data hewan berhasil ditambahkan'),
        ),
      );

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
    namaController.dispose();
    jenisController.dispose();
    pemilikController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Hewan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Hewan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: jenisController,
              decoration: const InputDecoration(
                labelText: 'Jenis Hewan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: pemilikController,
              decoration: const InputDecoration(
                labelText: 'Nama Pemilik',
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