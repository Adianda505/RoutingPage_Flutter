import 'package:flutter/material.dart';


class ItemData {
  final String imageName;
  final String Description;

  const ItemData({required this.imageName, required this.Description});
}

class DetailPage extends StatelessWidget {
  final String itemTitle;
  const DetailPage({super.key, required this.itemTitle});

  ItemData getItemData (String title){
    String titleClean = title.replaceAll(' ', '').replaceAll('-', '').toLowerCase();

    if (titleClean.contains('laptop')) {
    return const ItemData(
      imageName: 'YogaBook.jpg', 
      Description: 'Laptop adalah komputer portabel yang dirancang untuk bisa dibawa ke mana saja, dengan semua komponen utama (layar, keyboard, perangkat penunjuk, baterai, dll.) terintegrasi dalam satu unit yang bisa dilipat.');
    }
    
    if (titleClean.contains('handphone')) {
    return const ItemData(
      imageName: 'Xiaomi17.jpg', 
      Description: 'Handphone, atau telepon seluler (ponsel), adalah perangkat komunikasi elektronik portabel yang memungkinkan penggunanya melakukan panggilan suara dan mengirim pesan tanpa terhubung kabel');
    }

    if (titleClean.contains('televisi')) {
    return const ItemData(
      imageName: 'smartTv.jpg', 
      Description: 'Televisi adalah media komunikasi massa yang berfungsi mentransmisikan gambar bergerak dan suara dari jarak jauh, serta bisa juga merujuk pada perangkat fisiknya.');
    }

    if (titleClean.contains('smartwatch')) {
    return const ItemData(
      imageName: 'itelSmartWatch.jpg', 
      Description: 'Smartwatch adalah jam tangan pintar yang berfungsi sebagai komputer kecil di pergelangan tangan, terhubung dengan smartphone dan perangkat lain melalui Bluetooth, Wi-Fi, atau data seluler');
    }

    if (titleClean.contains('tablet')) {
    return const ItemData(
      imageName: 'GalaxyTab.jpg', 
      Description: 'Tablet adalah perangkat elektronik portabel dengan layar sentuh untuk berbagai tugas seperti menjelajah internet atau menonton video, dan juga sediaan padat yang mengandung obat yang dibuat dengan cara dikempa.');
    }
    
  return const ItemData(
    imageName: 'default.jpg',
    Description: 'Gambar tidak tersedia',
    );
  }

  @override
  Widget build(BuildContext context) {
      final ItemData itemData = getItemData(itemTitle);
      final String imagePath ='assets/images/${itemData.imageName}';

    return Scaffold(
      appBar:AppBar(
        title: Text("ItemTitle"),
        backgroundColor: Colors.indigo,
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
      ),
      body: Center(
        child: Column(    
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Image.asset(
            imagePath,
            width: 350,
            
          ),
              Text(
                itemTitle,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
              ),
              SizedBox(height: 16),
                Container(
                  width: 350,
                  height: 155,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.indigo,
                  ),
                 
                 child: Text(
                  itemData.Description,
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    color: Colors.white,
                  ),
                  
                  
                ),
                ),
          ],
        ),
      ),
      );
  }
}