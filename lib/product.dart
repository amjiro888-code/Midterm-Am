import 'package:flutter/material.dart';
import 'package:my_app/widgets/drawer.dart';


class Product extends StatelessWidget {
  const Product({super.key});
  final List<Map<String, dynamic>> products = const [
    {'name': 'ໂທລະສັບມືຖື', 'price': 900.00, 'icon': Icons.phone_android, 'color': Colors.blue},
    {'name': 'ແລັບທັອບ', 'price': 850.00, 'icon': Icons.laptop, 'color': Colors.green},
    {'name': 'ຫູຟັງ', 'price': 150.00, 'icon': Icons.headphones, 'color': Colors.red},
    {'name': 'ໂມງ', 'price': 299.00, 'icon': Icons.watch, 'color': Colors.orange},
    {'name': 'ແທັບເລັດ', 'price': 750.00, 'icon': Icons.tablet_android, 'color': Colors.teal},
    {'name': 'ກ້ອງຖ່າຍຮູບ', 'price': 500.00, 'icon': Icons.camera_alt, 'color': Colors.brown},
    {'name': 'ຄີບອດ', 'price': 335.00, 'icon': Icons.keyboard, 'color': Colors.indigo},
    {'name': 'ເມົ້າຄອມພິວເຕີ', 'price': 600.00, 'icon': Icons.mouse, 'color': Colors.pink},
    {'name': 'ຈໍຄອມພິວເຕີ', 'price': 750.00, 'icon': Icons.monitor, 'color': Colors.deepPurple},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawerBarrierDismissible:false ,
      appBar: AppBar(
        title:  Text(' ລາຍການສິນຄ້າ'),
        backgroundColor: const Color.fromARGB(255, 102, 100, 101),
        foregroundColor: Colors.white,
        elevation: 4, 
      ),
      drawer: AppDrawer(),
      body: Container(
        decoration: BoxDecoration(
          color: Colors.pink.shade50,
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: products.length,
          itemBuilder: (BuildContext context, int index) {
            final product = products[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              elevation: 5,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: product['color'].withOpacity(0.2),
                  child: Icon(
                    product['icon'] as IconData,
                    color: product['color'] as Color,
                    size: 30,
                  ),
                ),
                title: Text(
                  product['name'] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Text(
                  product['price'].toStringAsFixed(2),
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}