import 'package:flutter/material.dart';
import 'package:navigation/About_us.dart';
import 'package:navigation/Home_Page.dart';
import 'package:navigation/Signup_page.dart';

class LoginPage extends StatefulWidget {
  static const String id = 'Login_page';
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xffF9703B),
          centerTitle: true,
          title: Center(
            child: Text(
              'Login',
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
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20),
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
              SizedBox(height: 15),
              Text(
                'Login',
                style: TextStyle(
                  fontFamily: 'Rubik Medium',
                  fontSize: 24,
                  color: Color(0xff2D3142),
                ),
              ),
              SizedBox(height: 15),
              Text(
                'Login now to begin new journey \n with us :)',
                style: TextStyle(
                  fontFamily: 'Rubik Regular',
                  fontSize: 16,
                  color: Color(0xff4C5980),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                    fillColor: Color(0xffF8F9FA),
                    filled: true,
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 90, 89, 91),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 210, 208, 212),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 30, right: 30, top: 20),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Password',
                    prefixIcon: Icon(
                      Icons.lock_open_outlined,
                      color: Color(0xff4C5980),
                    ),
                    suffixIcon: Icon(
                      Icons.remove_red_eye_outlined,
                      color: Color(0xff4C5980),
                    ),

                    fillColor: Color(0xffF8F9FA),
                    filled: true,
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 90, 89, 91),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 210, 208, 212),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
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
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: TextStyle(
                      fontFamily: 'Rubik Regular',
                      fontSize: 16,
                      color: Color(0xff4C5980),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, SignupPage.id);
                    },
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                        fontFamily: 'Rubik Regular',
                        fontSize: 16,
                        color: Color(0xffF9703B),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
