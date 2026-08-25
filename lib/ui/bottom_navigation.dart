import 'package:bank/ui/account/my_account.dart';
import 'package:bank/ui/dashboard.dart';
import 'package:bank/ui/transaction/all_transactions.dart';
import 'package:bank/util/colors.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class BottomNavigation extends StatefulWidget {
  const new({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _page = 0;
  List<Widget> _pages = [Dashboard(), AllTransactions(), MyAccount()];
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        animationCurve: Curves.ease,
        backgroundColor: yellow,
        items: <Widget>[
          Icon(Icons.dashboard, size: 30),
          Icon(Icons.history, size: 30),
          Icon(Icons.account_box_outlined, size: 30),
        ],
        onTap: (index) {
          setState(() {
            _page = index;
          });
        },
      ),
      body: _pages[_page],
    );
  }
}
