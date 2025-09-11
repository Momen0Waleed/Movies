import 'package:flutter/material.dart';
import 'package:movies_app/core/theme_manager/theme_manager.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Search", style: Theme.of(context).textTheme.titleLarge,),);
  }
}
