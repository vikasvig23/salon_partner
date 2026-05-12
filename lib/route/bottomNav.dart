import 'package:flutter/material.dart';
import 'package:nikait_customer/ui/home/home_page.dart';
import 'package:nikait_customer/ui/profile/profileScreen.dart';
import 'package:nikait_customer/ui/services/servicePage.dart';



class Bottomnav extends StatefulWidget {
    const Bottomnav({Key? key}) : super(key: key);

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  int currentIndecValue =0;

  List ScreenList=[
    const HomePage(),
     const ServiceScreen(),
     const Profilescreen(),


  ];

  @override                                                                                        
  Widget build(BuildContext context) {
    return Scaffold(

      body: ScreenList[currentIndecValue],

      bottomNavigationBar: BottomNavigationBar(
       selectedItemColor: Theme.of(context).colorScheme.primary,
       unselectedItemColor: Theme.of(context).disabledColor,

    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        currentIndex: currentIndecValue,
        onTap: (value){
          setState(() {
            currentIndecValue=value;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.design_services_outlined),label: "Services"),
        //  BottomNavigationBarItem(icon: Icon(Icons.attach_money),label: "Earnings"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
        ],
      ),
    );
    
  }
}