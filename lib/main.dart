
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        drawer: SafeArea(
          child: Drawer(
           child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              DrawerHeader(                               
                decoration: BoxDecoration(color: const Color.fromARGB(255, 186, 253, 255)
                ),
              child: Icon(Icons.person),                                       
              ),
              ListTile(title: Text('LogIn'),
              shape: Border.fromBorderSide(BorderSide(width: 0)),
              ),
              ListTile(title: Text('Setting'),
              shape: Border.fromBorderSide(BorderSide(width: 0)),
              ),
              ListTile(title: Text('About'),
              shape: Border.fromBorderSide(BorderSide(width: 0)
              )
              ),
            ],
           ),
          ),
        ),
        appBar: AppBar(
            leading: Builder(
              builder: (context) {
                return IconButton(onPressed: () {
                  Scaffold.of(context).openDrawer();
                }, 
                icon: Icon(Icons.person));
              }
            ),
        ),
        bottomNavigationBar: NavigationBar(
          destinations: [
          NavigationDestination(
          icon: Icon(Icons.home), 
          label: 'Home'
          ),
          NavigationDestination(
          icon: Icon(Icons.location_on_rounded), 
          label: 'Location'
          ),
          NavigationDestination(
          icon: Icon(Icons.card_membership), 
          label: 'Membership'
          ),
          ]),
      ),
    );
  }
}