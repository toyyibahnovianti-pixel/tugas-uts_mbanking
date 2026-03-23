import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'myBCA',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyBCAHomePage(),
    );
  }
}

class MyBCAHomePage extends StatelessWidget {
  const MyBCAHomePage({super.key});

  final Color bcaPrimaryBlue = const Color(0xFF005697);
  final Color bcaBackgroundGray = const Color(0xFFF0F2F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bcaBackgroundGray,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildBlueHeader(),
            Stack(
              clipBehavior: Clip.none,
              children: [_buildMenuArea(context), _buildBalanceCard()],
            ),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: bcaPrimaryBlue,
      elevation: 0,
      title: Row(
        children: const [
          Icon(Icons.account_balance, color: Colors.white, size: 24),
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
          icon: const Icon(Icons.settings, color: Colors.white),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.logout, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildBlueHeader() {
    return Container(
      height: 120,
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
        ],
      ),
    );
  }

  Widget _buildMenuArea(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 100, left: 15, right: 15, bottom: 20),
      child: Column(
        children: [
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            childAspectRatio: 0.85,
            children: [
              _buildMenuItem(context, Icons.swap_horiz, "Transfer"),
              _buildMenuItem(context, Icons.credit_card, "Deposito"),
              _buildMenuItem(
                context,
                Icons.account_balance_wallet_outlined,
                "Welma",
              ),
              _buildMenuItem(context, Icons.event_note, "Jadwal"),
              _buildMenuItem(context, Icons.receipt_long, "e-Statement"),
              _buildMenuItem(context, Icons.point_of_sale, "Kredit"),
              _buildMenuItem(context, Icons.phone_android, "Flazz"),
              _buildMenuItem(context, Icons.qr_code_scanner, "Cardless"),
            ],
          ),
          const SizedBox(height: 25),
          _buildPromoBanner(),
        ],
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Positioned(
      top: -55,
      left: 20,
      right: 20,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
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
                Icon(Icons.credit_card_outlined, color: Colors.blue, size: 18),
                SizedBox(width: 8),
                Text(
                  "Tabungan Anda",
                  style: TextStyle(color: Colors.black54, fontSize: 13),
                ),
                Spacer(),
                Icon(Icons.more_vert, color: Colors.blue, size: 18),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              "Rp 10.500.000,00",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: -1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      width: double.infinity,
      height: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: const DecorationImage(
          image: NetworkImage(
            'https://www.bca.co.id/-/media/feature/home/cards-carousel/promo-banner.jpg',
          ),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, IconData icon, String label) {
    return GestureDetector(
      onTap: () => _showPopup(context, label),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.blue[50]!),
            ),
            child: Icon(icon, color: bcaPrimaryBlue, size: 22),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  void _showPopup(BuildContext context, String label) {
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(label),
        content: Text("Fitur $label akan segera tersedia!"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }
}
