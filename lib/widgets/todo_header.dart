import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_list_cubit/cubit/cubit/todo_cubit.dart';
import 'package:todo_list_cubit/models/todo_model.dart';
import 'package:todo_list_cubit/widgets/add_todo_field.dart';

class TodoHeader extends StatelessWidget {
  const TodoHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 24, bottom: 24, right: 24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Builder(
                        builder: (context) => IconButton(
                          padding: const EdgeInsets.only(left: 20, right: 8.0),
                          constraints: const BoxConstraints(),
                          icon: Icon(Icons.menu,
                              color: Theme.of(context).colorScheme.primary,
                              size: 30),
                          onPressed: () => Scaffold.of(context).openDrawer(),
                        ),
                      ),
                      Text(
                        'Tasks',
                        style: TextStyle(
                          fontFamily: GoogleFonts.aladin().fontFamily,
                          fontSize: 40,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 24.0),
                    child: BlocBuilder<TodoCubit, List<Todo>>(
                      builder: (context, todos) {
                        final pending =
                            todos.where((t) => !t.isCompleted).length;
                        return Container(
                          margin: const EdgeInsets.only(left: 38),
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            color:
                                Theme.of(context).colorScheme.primaryContainer,
                          ),
                          child: Text(
                            '$pending Active, ${todos.length} Total',
                            style: TextStyle(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer,
                              fontSize: 14,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              IconButton(
                padding: const EdgeInsets.only(left: 85, top: 10),
                constraints: const BoxConstraints(),
                icon: Icon(Icons.delete_sweep,
                    color: Theme.of(context).colorScheme.error, size: 30),
                onPressed: () {
                  context.read<TodoCubit>().deleteAllCompletedTodos();
                },
                tooltip: 'Clear completed',
              ),
            ],
          ),
          SizedBox(height: 20),
          AddTodoField(),
        ],
      ),
    );
  }
}
