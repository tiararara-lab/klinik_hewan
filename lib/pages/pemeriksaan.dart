import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/intl.dart';

import 'tambah_pemeriksaan.dart';

class PemeriksaanPage extends StatefulWidget {
  final String hewanId;
  final String namaHewan;

  const PemeriksaanPage({
    super.key,
    required this.hewanId,
    required this.namaHewan,
  });

  @override
  State<PemeriksaanPage> createState() => _PemeriksaanPageState();
}

class _PemeriksaanPageState extends State<PemeriksaanPage> {
  final supabase = Supabase.instance.client;

  final rupiah = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  List<Map<String, dynamic>> daftarPemeriksaan = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    getPemeriksaan();
  }

  Future<void> getPemeriksaan() async {
    try {
      final data = await supabase
          .from('pemeriksaan')
          .select()
          .eq('hewan_id', widget.hewanId)
          .order('created_at', ascending: false);

      if (!mounted) return;

      setState(() {
        daftarPemeriksaan = List<Map<String, dynamic>>.from(data);
        loading = false;
      });
    } catch (e) {
      debugPrint(e.toString());

      if (!mounted) return;

      setState(() {
        loading = false;
      });
    }
  }

  Future<void> tambahPemeriksaan() async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TambahPemeriksaanPage(
          hewanId: widget.hewanId,
        ),
      ),
    );

    if (hasil == true) {
      getPemeriksaan();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pemeriksaan ${widget.namaHewan}'),
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : daftarPemeriksaan.isEmpty
              ? const Center(
                  child: Text('Belum ada pemeriksaan'),
                )
              : ListView.builder(
                  itemCount: daftarPemeriksaan.length,
                  itemBuilder: (context, index) {
                    final item = daftarPemeriksaan[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: ListTile(
                        leading: const Icon(
                          Icons.medical_services,
                        ),
                        title: Text(
                          item['diagnosa'],
                        ),
                        subtitle: Text(
                          'Biaya: ${rupiah.format(item['biaya'])}',
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: tambahPemeriksaan,
        child: const Icon(Icons.add),
      ),
    );
  }
}