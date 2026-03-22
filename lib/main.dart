import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'myBCA Replica',
      theme: ThemeData(
        // Font Lato atau Roboto biasanya lebih pas, kita pakai default dulu
        primarySwatch: Colors.blue,
      ),
      home: const MyBCAHomePage(),
    );
  }
}

class MyBCAHomePage extends StatelessWidget {
  const MyBCAHomePage({super.key});

  // --- Daftar Warna myBCA yang Kompak ---
  final Color bcaPrimaryBlue = const Color(0xFF005697);
  final Color bcaBackgroundGray = const Color(0xFFF0F2F5); // Lebih abu-abu muda

  @override
  Widget build(BuildContext context) {
    // Scaffold untuk mengatur layar
    return Scaffold(
      backgroundColor: bcaBackgroundGray, // Latar belakang abu-abu terang
      // 1. AppBar Ramping (Materi: AppBar & Row)
      appBar: AppBar(
        backgroundColor: bcaPrimaryBlue,
        elevation: 0,
        title: Row(
          children: const [
            Icon(
              Icons.account_balance,
              color: Colors.white,
              size: 24,
            ), // Ikon Logo
            SizedBox(width: 8),
            Text(
              "myBCA",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings, color: Colors.white, size: 24),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.logout, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 5),
        ],
      ),

      // 2. Body Berjarak & Ramping (Materi: SingleChildScrollView, Container, Column, Row, Stack)
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- Bagian Biru Atas (Header & Nama) ---
            Container(
              height: 120, // Diperpendek dari 180
              width: double.infinity,
              color: bcaPrimaryBlue,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Selamat Datang,",
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  Text(
                    "Toyyibah Noviyanti",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                ],
              ),
            ),

            // --- Bagian Putih (Menumpuk) ---
            Stack(
              clipBehavior: Clip.none,
              children: [
                // 3. Container Area Menu & Iklan (Di bawah kartu saldo)
                Container(
                  width: double.infinity,
                  color: bcaBackgroundGray,
                  padding: const EdgeInsets.only(
                    top: 100,
                    left: 15,
                    right: 15,
                    bottom: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // --- Grid Menu Ramping (Materi: GridView 4 Kolom) ---
                      GridView.count(
                        shrinkWrap:
                            true, // PENTING: Agar tidak error di dalam Scroll
                        physics:
                            const NeverScrollableScrollPhysics(), // Mematikan scroll internal
                        crossAxisCount: 4, // 4 Kolom
                        mainAxisSpacing: 10, // Jarak vertikal dipersempit
                        crossAxisSpacing: 10, // Jarak horizontal dipersempit
                        childAspectRatio:
                            0.85, // PENTING: Membuat item jadi lebih 'langsing' vertikal
                        children: [
                          _buildMenuItem(context, Icons.swap_horiz, "Transfer"),
                          _buildMenuItem(
                            context,
                            Icons.credit_card,
                            "Deposito",
                          ),
                          _buildMenuItem(
                            context,
                            Icons.account_balance_wallet_outlined,
                            "Welma",
                          ),
                          _buildMenuItem(
                            context,
                            Icons.event_note,
                            "Transaksi Terjadwal",
                          ),
                          _buildMenuItem(
                            context,
                            Icons.receipt_long,
                            "e-Statement",
                          ),
                          _buildMenuItem(
                            context,
                            Icons.point_of_sale,
                            "Kredit Konsumen",
                          ),
                          _buildMenuItem(context, Icons.phone_android, "Flazz"),
                          _buildMenuItem(
                            context,
                            Icons.qr_code_scanner,
                            "Cardless",
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      // --- Bagian Promo Ramping (Materi: Container & ListView horizontal) ---
                      Container(
                        width: double.infinity,
                        height: 110, // Diperpendek
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          image: const DecorationImage(
                            image: NetworkImage(
                              'https://www.bca.co.id/-/media/feature/home/cards-carousel/promo-banner.jpg',
                            ), // Iklan BCA Asli
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 4. KARTU SALDO Menumpuk & Ramping (Materi: Stack, Container, BoxShadow, Row, Column)
                Positioned(
                  top: -55, // Mengangkat kartu lebih sedikit
                  left: 20,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Icon(
                              Icons.credit_card_outlined,
                              color: Colors.blue,
                              size: 18,
                            ),
                            SizedBox(width: 8),
                            Text(
                              "Tabungan Anda",
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 13,
                              ),
                            ),
                            Spacer(),
                            Icon(Icons.more_vert, color: Colors.blue, size: 18),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: const [
                            Text(
                              "Rp",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "10.500.000,00",
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                letterSpacing: -1,
                              ), // Lebih padat
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi Pembantu untuk Ikon Menu Ramping (Materi: GestureDetector, Container Bulat, Column, Row, Image/Icon)
  Widget _buildMenuItem(BuildContext context, IconData icon, String label) {
    return GestureDetector(
      // Efek Pop-up saat diklik (Untuk Memenuhi Syarat Pertemuan 4)
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(label),
            content: Text("Fitur $label akan segera tersedia!"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Tutup"),
              ),
            ],
          ),
        );
      },
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center, // Ikon dan teks di tengah vertikal
        children: [
          // 5. Wadah Ikon Bulat (Penyebutan materi: Container, Shape)
          Container(
            padding: const EdgeInsets.all(10), // Padding dipersempit (20 -> 10)
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle, // Membuat bulat
              border: Border.all(color: Colors.blue[100]!), // Garis tepi tipis
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            // Ikon didownsize (diperkecil) dari 28 ke 22
            child: Icon(icon, color: bcaPrimaryBlue, size: 22),
          ),
          const SizedBox(height: 6), // Jarak ikon ke teks dipersempit
          // 6. Label Teks (Materi: Teks)
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ), // Teks dikecilkan (11 -> 10)
            maxLines: 2,
            overflow: TextOverflow
                .ellipsis, // Jika terlalu panjang, gunakan titik-titik
          ),
        ],
      ),
    );
  }
}
