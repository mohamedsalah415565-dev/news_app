import 'package:flutter/material.dart';
import 'package:news_app/home/category_details/source/source_tab.dart';
import 'package:news_app/home/news/news_widget.dart';
import 'package:news_app/model/source_response.dart';
import 'package:news_app/utils/apptheme.dart';

class SourceWidget extends StatefulWidget {
  final List<Source> sourceList;

  const SourceWidget({super.key, required this.sourceList});

  @override
  State<SourceWidget> createState() => _SourceWidgetState();
}

class _SourceWidgetState extends State<SourceWidget> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sourceList.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            onTap: (index) {
              selectedIndex = index;
              setState(() {});
            },
            tabAlignment: .start,
            indicatorColor: Theme.of(context).splashColor,
            dividerColor: Apptheme.transparent,
            tabs: widget.sourceList.map((source) {
              return SourceTab(
                source: source,
                isSelected: selectedIndex == widget.sourceList.indexOf(source),
              );
            }).toList(),
          ),
          Expanded(child: NewsWidget(source: widget.sourceList[selectedIndex])),
        ],
      ),
    );
  }
}
