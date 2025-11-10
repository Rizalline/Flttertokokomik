import 'package:flutter/material.dart';

const Color bgColor = Color(0xFFFFFFFF);
const Color textColor = Color(0xFF111111);
const Color mutedColor = Color(0xFF555555);
const Color cardColor = Color(0xFFFAFAFA);
const Color borderColor = Color(0xFFE5E5E5);
const Color shadowColor = Color.fromRGBO(0, 0, 0, 0.05);

class NextPage extends StatelessWidget {
  const NextPage({super.key});

  final List<Map<String, String>> books = const [
    {
      "id": "1",
      "title": "しめじシミュレーション 1",
      "author": "つくみず",
      "year": "2020",
      "price": "Rp 55.000",
      "desc": "Volume pertama dari Shimeji Simulation karya Tsukumizu. Kisah surealis tentang kehidupan sehari-hari dua gadis aneh di dunia pasca apokaliptik.",
      "img": "assets/images/Shimeji-Simulation-Volume1.jpg"
    },
    {
      "id": "2",
      "title": "しめじシミュレーション 2",
      "author": "つくみず",
      "year": "2021",
      "price": "Rp 60.000",
      "desc": "Lanjutan dari volume pertama, eksplorasi dunia Shijima dan Majime semakin dalam dan penuh misteri.",
      "img": "assets/images/Shimeji-Simulation-Volume2.jpg"
    },
    {
      "id": "3",
      "title": "しめじシミュレーション 3",
      "author": "つくみず",
      "year": "2022",
      "price": "Rp 65.000",
      "desc": "Cerita menjadi semakin kompleks dengan munculnya karakter baru dan rahasia masa lalu yang mulai terungkap.",
      "img": "assets/images/Shimeji-Simulation-Vol3.jpg"
    },
    {
      "id": "4",
      "title": "しめじシミュレーション 4",
      "author": "つくみず",
      "year": "2023",
      "price": "Rp 70.000",
      "desc": "Volume ini berfokus pada eksplorasi dunia di luar sekolah, dengan visual yang memanjakan mata dan tema eksistensial yang dalam.",
      "img": "assets/images/a1186340f0a80e33a13752037e6007f18b53ef2d.jpeg"
    },
    {
      "id": "5",
      "title": "しめじシミュレーション 5",
      "author": "つくみず",
      "year": "2024",
      "price": "Rp 75.000",
      "desc": "Volume terbaru dari seri Shimeji Simulation. Menghadirkan penutupan emosional dan penuh makna dari perjalanan karakter utama.",
      "img": "assets/images/s-l1200.webp"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(color: shadowColor, blurRadius: 8, offset: const Offset(0, 2))
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset('assets/images/20250406_211959.jpg', fit: BoxFit.cover),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("コミックコレクション",
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
                      SizedBox(height: 4),
                      Text("Koleksi Komik", style: TextStyle(color: mutedColor, fontSize: 12)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Align(
                alignment: Alignment.centerLeft,
                child: Text("しめじシミュレーション シリーズ",
                    style: TextStyle(color: mutedColor, fontSize: 14)),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: GridView.builder(
                  itemCount: books.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) {
                    final b = books[index];
                    return Container(
                      decoration: BoxDecoration(
                        color: cardColor,
                        border: Border.all(color: borderColor),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(color: shadowColor, blurRadius: 6, offset: const Offset(0, 2))
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetailPage(book: b),
                                  ),
                                );
                              },
                              child: ClipRRect(
                                borderRadius:
                                    const BorderRadius.vertical(top: Radius.circular(10)),
                                child: Image.asset(b['img']!, fit: BoxFit.cover),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(b['title']!,
                                    style: const TextStyle(fontWeight: FontWeight.w700)),
                                const SizedBox(height: 4),
                                Text(b['author']!,
                                    style: const TextStyle(color: mutedColor, fontSize: 12)),
                                const SizedBox(height: 6),
                                Text(b['price']!,
                                    style: const TextStyle(
                                        color: Colors.blue, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.black,
                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(6)),
                                    ),
                                    onPressed: () {},
                                    child: const Text("Tambah ke Keranjang",
                                        style: TextStyle(fontSize: 12, color: Colors.white)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: borderColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('← Kembali'),
                ),
              ),
              const SizedBox(height: 8),
              const Text("Mobile Programing - Rizal Efendi - 23670033",
                  style: TextStyle(color: mutedColor, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Map<String, String> book;
  const DetailPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(book['title']!, style: const TextStyle(color: textColor)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(book['img']!, width: 130, height: 180, fit: BoxFit.cover),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(book['title']!,
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                      const SizedBox(height: 6),
                      Text(book['author']!, style: const TextStyle(color: mutedColor)),
                      const SizedBox(height: 6),
                      Text('Tahun: ${book['year']}',
                          style: const TextStyle(color: mutedColor)),
                      const SizedBox(height: 6),
                      Text(book['price']!,
                          style: const TextStyle(
                              color: Colors.blue, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(book['desc'] ?? '',
                style: const TextStyle(color: mutedColor, fontSize: 13)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape:
                        RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('${book['title']} telah ditambahkan ke keranjang!'),
                    behavior: SnackBarBehavior.floating,
                    duration: const Duration(seconds: 2),
                  ));
                },
                child: const Text("Tambah ke Keranjang",
                    style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: borderColor),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 12)),
                onPressed: () => Navigator.pop(context),
                child: const Text('← Kembali'),
              ),
            ),
            const SizedBox(height: 8),
            const Text("Mobile Programing - Rizal Efendi - 23670033",
                style: TextStyle(color: mutedColor, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
