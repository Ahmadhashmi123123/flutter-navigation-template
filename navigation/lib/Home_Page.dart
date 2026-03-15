import 'package:flutter/material.dart';
import 'package:navigation/About_us.dart';
import 'package:navigation/Login_page.dart';
import 'package:navigation/Signup_page.dart';

class HomePage extends StatefulWidget {
  static const String id = 'Home_page';
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0xffF9703B),
            centerTitle: true,
            title: Center(
              child: Text(
                'Home',
                style: TextStyle(
                  fontFamily: 'Rubik Medium',
                  fontSize: 25,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Container(
                  decoration: BoxDecoration(color: Color(0xffF9703B)),
                  child: Text(
                    'Developer Info: ',
                    style: TextStyle(
                      backgroundColor: Color(0xffF9703B),
                      fontFamily: 'Rubik Regular',
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
                UserAccountsDrawerHeader(
                  decoration: BoxDecoration(color: Color(0xffF9703B)),
                  currentAccountPicture: CircleAvatar(
                    backgroundImage: AssetImage('images/me.jpg'),
                    radius: 15,
                  ),
                  accountName: Text(
                    'Ahmad Hashmi',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Rubik Regular',
                    ),
                  ),
                  accountEmail: Text(
                    'ahmadhashmi123123@gmail.com',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Rubik Regular',
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.edit, color: Color(0xffF9703B)),
                  title: Text(
                    'About Us',
                    style: TextStyle(
                      fontFamily: 'Rubik Regular',
                      color: Colors.black,
                    ),
                  ),
                  onTap: () {
                    Navigator.pushNamed(context, AboutUs.id);
                  },
                ),
              ],
            ),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image(
                    image: AssetImage('images/logo.png'),
                    height: 50,
                    width: 50,
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Maintenance',
                        style: TextStyle(
                          fontFamily: 'Rubik Medium',
                          fontSize: 24,
                          color: Color(0xff2D3142),
                        ),
                      ),
                      Text(
                        'Box',
                        style: TextStyle(
                          fontFamily: 'Rubik Medium',
                          fontSize: 24,
                          color: Color(0xffF9703B),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 35),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, LoginPage.id);
                },
                child: Container(
                  height: 50,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Color(0xffF9703B),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      'Login',
                      style: TextStyle(
                        fontFamily: 'Rubik Regular',
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, SignupPage.id);
                },
                child: Container(
                  height: 50,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Color(0xffF9703B),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        fontFamily: 'Rubik Regular',
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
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
