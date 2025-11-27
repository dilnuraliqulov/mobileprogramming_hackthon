
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'home_content.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: buildAppBar(),
        body: const TabBarView(
          children: [
            Tabs(),
            Tabs(),
            Tabs(),
          ],
        ),
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      title: Text("News App"),
      bottom: TabBar(
        isScrollable:true,
        tabs: [
          Tab(child: Text("Latest News"),),
          Tab(child: Text("Main"),),
          Tab(child: Text("Most viewed"),),
        ],
      ),
      actions: const [
        Padding(
          padding: EdgeInsets.all(10),
          child: Icon(Icons.search),
        )
      ],
    );
  }

}