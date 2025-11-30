import 'package:flutter/material.dart';
import 'package:flutter_base/pages/cart/index.dart';
import 'package:flutter_base/pages/category/index.dart';
import 'package:flutter_base/pages/home/index.dart';
import 'package:flutter_base/pages/mine/index.dart';


class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Map<String,String>> _tabs = [
    {
      'title': '首页',
      'icon': 'lib/assets/home_normal.png',
      'activeIcon': 'lib/assets/home_active.png',
    },
    {
      'title': '分类',
      'icon': 'lib/assets/pro_normal.png',
      'activeIcon': 'lib/assets/pro_active.png',
    },
    {
      'title': '购物车',
      'icon': 'lib/assets/cart_normal.png',
      'activeIcon': 'lib/assets/cart_active.png',
    },
    {
      'title': '我的',
      'icon': 'lib/assets/my_normal.png',
      'activeIcon': 'lib/assets/my_active.png',    
    },
  ];
  List<BottomNavigationBarItem> _getTabBarWidget(){
    return List.generate(_tabs.length, (index) {
        return BottomNavigationBarItem(
          icon: Image.asset(_tabs[index]['icon']!,width:30,height:30,),
          activeIcon: Image.asset(_tabs[index]['activeIcon']!,width:30,height:30,),
          label: _tabs[index]['title'],
          
        );
    }).toList();
  }
  
  List<Widget> _getChildrenWidget(){
    return [
      HomeView(),
      CategoryView(),
      CartView(),
      MineView(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: _getChildrenWidget(),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: _getTabBarWidget(),
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue,
        showUnselectedLabels: true,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}