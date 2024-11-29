import 'package:flutter/material.dart';
import 'package:taskit/src/branding/app_icons.dart';

class FilterGroupingIcon extends StatelessWidget {
  const FilterGroupingIcon({super.key});

  @override
  Widget build(BuildContext context) {

    return MenuAnchor(
      alignmentOffset: const Offset(-72,1),
      builder: (context, controller, child) {
        return Badge(
          alignment: const Alignment(0.7, -0.7),
          isLabelVisible: true,
          child: IconButton(
            onPressed: () {
              if (controller.isOpen) {
                controller.close();
              } else {
                controller.open();
              }
            },
            icon: const Icon(AppIcons.filterGroup),
          ),
        );
      },
      menuChildren: [
        Container(
          margin: EdgeInsets.only(right:36),
          padding: const EdgeInsets.all(8.0),
          child: Text('Grouping',style: Theme.of(context).textTheme.bodySmall,),
        ),
        Divider(),
        MenuItemButton(
          onPressed: () => print("Option 1 selected"),
          child: const Text("Option 1"),
        ),
        MenuItemButton(
          onPressed: () => print("Option 2 selected"),
          child: const Text("Option 2"),
        ),
        // Divider as a Menu Item
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8.0),
          child: Divider(),
        ),
        MenuItemButton(
          onPressed: () => print("Option 3 selected"),
          child: const Text("Option 3"),
        ),
        MenuItemButton(
          onPressed: () => print("Option 4 selected"),
          child: const Text("Option 4"),
        ),
      ],
    );


  }


}

