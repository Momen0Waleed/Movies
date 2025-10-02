import 'package:flutter/material.dart';

class BrowseView extends StatelessWidget {
  const BrowseView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Browse", style: Theme.of(context).textTheme.titleLarge,),);
  }
}
