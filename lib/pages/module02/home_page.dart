import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('GemStore',)),
       // leading: IconButton(onPressed: (){}, icon: Icon(Icons.draw)),
        actions: [IconButton(onPressed: (){}, icon: Icon(Icons.notifications))],
      ),
      drawer: Drawer( child:  
        ListView(
          children: [
            DrawerHeader( decoration: BoxDecoration(
              color: Colors.blueGrey,
            ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                CircleAvatar(
                  maxRadius: 35,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Colors.blueGrey, size: 40,),
                ),
                SizedBox(height: 10,),
                Text('Muzaffar Zaman', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),),
               // SizedBox(height: 5,),
                Text('muzaffarzaman211@gmail.com', style: TextStyle( color: Colors.white, fontSize: 15),),
              ],
              )

             
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings '),
              onTap: () {
              },
            ),
          ],
        ),
      ),
      body: SafeArea(child: 
        Row(
          children: [
            ElevatedButton(onPressed: (){}, 
            style: ElevatedButton.styleFrom(

            ),
            child: Text('data')),
          ],
        ),
      ),
    );
  }
}
  