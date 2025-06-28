import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/resources/color_manger/color_manger.dart';
import 'package:movie_app/core/resources/constant_manager/constant_manager.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/components/browse_widget.dart';
import 'package:movie_app/presentation/main_layout/tabs/browse/components/tab_design.dart';

class BrowseTab extends StatefulWidget {
  const BrowseTab({super.key});
  @override
  State<BrowseTab> createState() => _BrowseTabState();
}

class _BrowseTabState extends State<BrowseTab> {
  int selectedTabIndex = 0;
  List<Tab> tabItems = [
    Tab(text: "Action"),
    Tab(text: "Ahmed"),
    Tab(text: "Action"),
    Tab(text: "Action"),
    Tab(text: "Action"),
    Tab(text: "Action"),
    Tab(text: "Action"),
  ];
  Color selectedBackGroundColor = ColorManager.yellow;
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {

    return Container(
      color: ColorManager.black,
      width: double.infinity,
      height: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 2,
            child: DefaultTabController(
              length:tabItems.length,
              child: TabBar(
                dividerColor: ColorManager.transparent,
                onTap: (int selectedTab) {
                  selectedTabIndex = selectedTab;
                  setState(() {
                  });
                },
                isScrollable: true,
                tabs: [
                  for(int i =0 ; i<tabItems.length;i++)
                    TabDesign(isSelected: selectedTabIndex==i, tab:tabItems[i]),
                ],
              ),
            ),
          ),
          Expanded(flex:11,child: ListView.separated(itemBuilder: (context,index){
            return BrowseWidget(imageOne: ConstantManager.imagesOfBrowse[index], imageTwo: ConstantManager.imagesOfBrowse[++index],);
          }, separatorBuilder: (context,index){
           return Divider(height: 10,color: ColorManager.transparent,);
          }, itemCount:ConstantManager.imagesOfBrowse.length,))
        ],
      ),
    );
  }
}
