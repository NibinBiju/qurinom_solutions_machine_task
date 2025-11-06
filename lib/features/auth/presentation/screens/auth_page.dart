import 'package:flutter/material.dart';
import 'package:qurinom_solutions_machine_task/features/auth/widget/custom_textfield.dart';

class AuthPage extends StatelessWidget {
  AuthPage({super.key});

  final TextEditingController _emailTexteditController =
      TextEditingController();
  final TextEditingController _passwordTexteditController =
      TextEditingController();

  final GlobalKey<FormState> _emailKey = GlobalKey();
  final GlobalKey<FormState> _passKey = GlobalKey();

  final List<String> tabs = ['Customer', 'Vendor'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TopCardWidget(),
                Container(
                  color: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 60, horizontal: 10),
                  child: Column(
                    spacing: 20,
                    children: [
                      CustomTextField(
                        controller: _emailTexteditController,
                        label: 'Email',
                        isEmail: true,
                        globalKey: _emailKey,
                      ),
                      CustomTextField(
                        globalKey: _passKey,
                        controller: _passwordTexteditController,
                        label: 'Password',
                        isPassword: true,
                      ),
                      SizedBox(height: 50),
                      //auth button
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(17),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Center(
                          child: Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            //navibar
            AuthCustonNaviBar(tabs: tabs),
          ],
        ),
      ),
    );
  }
}

class AuthCustonNaviBar extends StatefulWidget {
  const AuthCustonNaviBar({super.key, required this.tabs});
  final List<String> tabs;

  @override
  State<AuthCustonNaviBar> createState() => _AuthCustonNaviBarState();
}

class _AuthCustonNaviBarState extends State<AuthCustonNaviBar> {
  int selectedTabId = 0;

  void onTabTap(int index) {
    setState(() {
      selectedTabId = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    return Positioned(
      top: 240,
      left: 8,
      right: 8,
      child: AnimatedContainer(
        padding: EdgeInsets.all(8),
        duration: Duration(milliseconds: 400),
        margin: EdgeInsets.all(20),
        height: 60,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              offset: Offset(1, 0),
              color: const Color.fromARGB(255, 48, 48, 48),
              blurRadius: 7,
            ),
          ],
          borderRadius: BorderRadius.circular(50),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            widget.tabs.length,
            (index) => GestureDetector(
              onTap: () => onTabTap(index),
              child: AnimatedContainer(
                duration: Duration(milliseconds: 600),
                height: 60,
                width: width * 0.4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  color: selectedTabId == index ? Colors.orange : Colors.white,
                ),
                child: Center(
                  child: Text(
                    widget.tabs[index],
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w500,
                      color: selectedTabId == index
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TopCardWidget extends StatelessWidget {
  const TopCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      padding: EdgeInsets.only(bottom: 60, left: 10, right: 10, top: 10),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(23),
          bottomRight: Radius.circular(23),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'Welcome',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          Text(
            'User type',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          Text(
            'Login and continue',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
