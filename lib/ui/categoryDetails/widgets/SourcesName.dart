import 'package:flutter/material.dart';
import 'package:news_app/models/SourcesResponse.dart';

class Sourcesname extends StatelessWidget {
  Sources sources;
  bool isSelected;
  Sourcesname({super.key,required this.sources,required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Text("${sources.name}",style:isSelected?Theme.of(context).textTheme.headlineMedium:Theme.of(context).textTheme.labelLarge,);
  }
}
