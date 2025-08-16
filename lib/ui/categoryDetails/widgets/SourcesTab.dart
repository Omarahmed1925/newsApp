import 'package:flutter/material.dart';
import 'package:news_app/models/SourcesResponse.dart';
import 'package:news_app/ui/categoryDetails/widgets/SourcesName.dart';
import 'package:news_app/ui/news/newsDetails.dart';
import 'package:news_app/utils/app_colors.dart';

class Sourcestab extends StatefulWidget {
  List<Sources> sources = [];

  Sourcestab({super.key,required this.sources});

  @override
  State<Sourcestab> createState() => _SourcestabState();
}

class _SourcestabState extends State<Sourcestab> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return DefaultTabController(length: widget.sources.length,
        child:Column(
          children: [
            TabBar(
              onTap:(index) {
                selectedIndex = index;
                setState(() {

                });
              },
              isScrollable:true,
              tabAlignment:TabAlignment.start,
              dividerColor:AppColors.TransparentColor,
              tabs:
              widget.sources.map((source) {
                return Sourcesname(sources: source,
                  isSelected:selectedIndex==widget.sources.indexOf(source),);
              },).toList(),
            ),
            SizedBox(height:height*0.0176,),
            Newsdetails(sources:widget.sources[selectedIndex]),

          ],
        )
    );
  }
}
