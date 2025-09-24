import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_list_cubit/cubit/cubit/theme_cubit.dart';

class TodoDrawer extends StatelessWidget {
  final bool isGridView;
  final ValueChanged<bool> onGridViewChanged;

  const TodoDrawer({
    super.key,
    required this.isGridView,
    required this.onGridViewChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Tasks Menu',
                  style: TextStyle(
                    fontFamily: GoogleFonts.aladin().fontFamily,
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 30,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.menu_open,
                    color: Theme.of(context).colorScheme.onPrimary,
                    size: 35,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.create_new_folder_outlined),
            title: Text('New Folder'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.select_all),
            title: Text('Select Notes'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          SwitchListTile(
            title: Text('Dark Theme'),
            value: context.watch<ThemeCubit>().state == ThemeMode.dark,
            onChanged: (bool value) {
              context.read<ThemeCubit>().toggleTheme();
            },
            secondary: Icon(Icons.brightness_6_outlined),
          ),
          SwitchListTile(
            title: Text(isGridView ? 'List Mode' : 'Grid Mode'),
            value: isGridView,
            onChanged: onGridViewChanged,
            secondary: Icon(isGridView ? Icons.view_list : Icons.grid_view),
          ),
        ],
      ),
    );
  }
}
