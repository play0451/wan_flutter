import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wan_flutter/pages/shceme/scheme_tab_detail_page.dart';

import '../../entity/category_info.dart';

class SchemeTabPage extends StatefulWidget {
  final List<CategoryInfo> itemList;

  const SchemeTabPage({super.key, required this.itemList});

  @override
  State<SchemeTabPage> createState() => _SchemeTabPageState();
}

class _SchemeTabPageState extends State<SchemeTabPage>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    List<Tab> tabList = widget.itemList.map((item) {
      return Tab(text: item.name);
    }).toList();

    TabController tabController =
        TabController(length: tabList.length, vsync: this);

    List<Widget> tabViewList = widget.itemList.map((item) {
      return SchemeTabDetailPage(info: item);
    }).toList();

    return Scaffold(
        appBar: AppBar(
          titleSpacing: 0.0,
          title: Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: TabBar(
              isScrollable: true,
              tabs: tabList,
              tabAlignment: TabAlignment.start,
              controller: tabController,
              dividerHeight: 0.0,
            ),
          ),
        ),
        body: TabBarView(
          controller: tabController,
          children: tabViewList,
        ));
  }
}
