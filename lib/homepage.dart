import 'package:flutter/material.dart';

const Color bgColor = Color(0xFFFFFFFF);
const Color textColor = Color(0xFF111111);
const Color mutedColor = Color(0xFF555555);
const Color cardColor = Color(0xFFFAFAFA);
const Color borderColor = Color(0xFFE5E5E5);
const Color shadowColor = Color.fromRGBO(0, 0, 0, 0.05);

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> books = const [
    {
      "id": "1",
      "title": "少女終末旅行 1",
      "author": "つくみず",
      "year": "2014",
      "price": "Rp 85.000",
      "desc": "Volume pertama petualangan Chito dan Yuuri di dunia pasca-kehancuran.",
      "img": "assets/images/Shoujo_Shuumatsu_Ryokou_Volume_1.jpg"
    },
    {
      "id": "2",
      "title": "少女終末旅行 2",
      "author": "つくみず",
      "year": "2015",
      "price": "Rp 90.000",
      "desc": "Kisah berlanjut saat mereka menjelajahi reruntuhan dengan rasa ingin tahu yang besar.",
      "img": "assets/images/Shoujo_Shuumatsu_Ryokou_Volume_2.jpg"
    },
    {
      "id": "3",
      "title": "少女終末旅行 3",
      "author": "つくみず",
      "year": "2016",
      "price": "Rp 95.000",
      "desc": "Mereka menemukan peninggalan misterius yang memicu pertanyaan tentang kehidupan manusia.",
      "img": "assets/images/Shoujo_Shuumatsu_Ryokou_Volume_3.jpg"
    },
    {
      "id": "4",
      "title": "少女終末旅行 4",
      "author": "つくみず",
      "year": "2017",
      "price": "Rp 98.000",
      "desc": "Perjalanan semakin sepi, tapi penuh makna tentang eksistensi dan kesepian.",
      "img": "assets/images/Shoujo_Shuumatsu_Ryokou_Volume_4.jpg"
    },
    {
      "id": "5",
      "title": "少女終末旅行 5",
      "author": "つくみず",
      "year": "2018",
      "price": "Rp 100.000",
      "desc": "Volume ini menggambarkan perjalanan emosional yang lebih dalam antara dua sahabat.",
      "img": "assets/images/Shoujo_Shuumatsu_Ryokou_Volume_5.jpg"
    },
    {
      "id": "6",
      "title": "少女終末旅行 6",
      "author": "つくみず",
      "year": "2019",
      "price": "Rp 105.000",
      "desc": "Penutup yang mengharukan dari kisah dua gadis di dunia yang telah berakhir.",
      "img": "assets/images/Shoujo_Shuumatsu_Ryokou_Volume_6.png"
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
                child: Text("ボリュームリスト",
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
                  onPressed: () => Navigator.pushNamed(context, '/next'),
                  child: const Text('← Selanjutnya'),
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
                onPressed: () {},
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
