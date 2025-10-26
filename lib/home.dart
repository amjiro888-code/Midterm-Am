//
import 'package:flutter/material.dart';
import 'package:my_app/widgets/drawer.dart';


class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child:Text('ໜ້າ Home (ໜ້າຫຼັກ)')) ,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
     drawer: AppDrawer(),
      body: SingleChildScrollView( 
        child: Center(
          child: Column(
            children: [
              RichText(
                text: TextSpan(
                  style: DefaultTextStyle.of(context).style.copyWith(fontSize: 24, color: Colors.black),
                  children: <TextSpan>[
                    TextSpan(text: 'ຍິນດີຕ້ອນຮັບສູ່ ', style: TextStyle(fontWeight: FontWeight.normal,decoration: TextDecoration.none,)),
                    TextSpan(text: 'ໜ້າຫຼັກ', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple,decoration: TextDecoration.none,)),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  'ກົດປຸ່ມເມນູ (Drawer) ດ້ານຊ້າຍເທິງ',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon:  Icon(Icons.menu_open),
                label:  Text('ເປີດເມນູ'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: const TextStyle(fontSize: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}