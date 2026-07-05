import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'tambah_hewan.dart';
import 'pemeriksaan.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final supabase = Supabase.instance.client;

  List<Map<String, dynamic>> daftarHewan = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    getHewan();
  }

  Future<void> getHewan() async {
    try {
      final data = await supabase
          .from('hewan')
          .select()
          .order('created_at', ascending: false);

      if (!mounted) return;

      setState(() {
        daftarHewan = List<Map<String, dynamic>>.from(data);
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

  Future<void> logout() async {
    await supabase.auth.signOut();

    if (!mounted) return;

    Navigator.pushReplacementNamed(context, '/');
  }

  Future<void> tambahHewan() async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TambahHewanPage(),
      ),
    );

    if (hasil == true) {
      getHewan();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Klinik Hewan Tutu'),
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : daftarHewan.isEmpty
              ? const Center(
                  child: Text('Belum ada data hewan'),
                )
              : ListView.builder(
                  itemCount: daftarHewan.length,
                  itemBuilder: (context, index) {
                    final hewan = daftarHewan[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: ListTile(
                        leading: const Icon(Icons.pets),
                        title: Text(
                          hewan['nama_hewan'],
                        ),
                        subtitle: Text(
                          '${hewan['jenis_hewan']} • Pemilik: ${hewan['nama_pemilik']}',
                        ),
                        trailing:
                            const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PemeriksaanPage(
                                hewanId: hewan['id'],
                                namaHewan: hewan['nama_hewan'],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: tambahHewan,
        child: const Icon(Icons.add),
      ),
    );
  }
}