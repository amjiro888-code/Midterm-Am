
import 'package:flutter/material.dart';
import 'package:my_app/widgets/drawer.dart';

class Developer extends StatelessWidget {
  const Developer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Developer'),
      ),
      drawer: AppDrawer(),
       body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
             CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/am.png'),
            ),
             SizedBox(height: 20),
             Text(
              'Am Jio',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
             SizedBox(height: 10),
             Text(
              'ຂໍ້ມູນຜູ້ໃຊ້',style: TextStyle(fontSize: 25,color: Colors.blue),
              textAlign: TextAlign.center,
            ),
            const Divider(height: 40),
            ListTile(
              leading:  Icon(Icons.email),
              title:  Text('amjro@gmail.com',style: TextStyle(fontSize: 25),),
            ),
            ListTile(
              leading: Icon(Icons.phone,color: Colors.blue,),
              title:  Text('+856 20 9999 9999',style: TextStyle(fontSize: 25),),
            ),
            ListTile(
              leading: Icon(Icons.facebook,color: Colors.blue,),
              title: Text("am gen Z",style: TextStyle(fontSize: 25),),
            )
          ],
        ),
      ),
    );
  }
}