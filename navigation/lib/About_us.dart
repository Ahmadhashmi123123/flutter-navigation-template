import 'package:flutter/material.dart';
import 'package:navigation/Home_Page.dart';
import 'package:navigation/Login_page.dart';
import 'package:navigation/Signup_page.dart';

class AboutUs extends StatefulWidget {
  static const String id = 'About_us';
  const AboutUs({super.key});

  @override
  State<AboutUs> createState() => _AboutUsState();
}

class _AboutUsState extends State<AboutUs> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xffF9703B),
          centerTitle: true,
          title: Center(
            child: Text(
              'About Us',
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
                leading: Icon(Icons.home, color: Color(0xffF9703B)),
                title: Text(
                  'Home',
                  style: TextStyle(
                    fontFamily: 'Rubik Regular',
                    color: Colors.black,
                  ),
                ),
                onTap: () {
                  Navigator.pushNamed(context, HomePage.id);
                },
              ),
              ListTile(
                leading: Icon(Icons.ios_share, color: Color(0xffF9703B)),
                title: Text(
                  'Sign Up',
                  style: TextStyle(
                    fontFamily: 'Rubik Regular',
                    color: Colors.black,
                  ),
                ),
                onTap: () {
                  Navigator.pushNamed(context, SignupPage.id);
                },
              ),
              ListTile(
                leading: Icon(Icons.login, color: Color(0xffF9703B)),
                title: Text(
                  'Login',
                  style: TextStyle(
                    fontFamily: 'Rubik Regular',
                    color: Colors.black,
                  ),
                ),
                onTap: () {
                  Navigator.pushNamed(context, LoginPage.id);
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
            Text(
                'My name is Muhammad Ahmad Rehman Hashmi and it is a test app',
                style: TextStyle(
                  fontFamily: 'Rubik Regular',
                  fontSize: 16,
                  color: Color(0xff4C5980),
                ),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}
