import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list_cubit/cubit/cubit/todo_cubit.dart';
import 'package:todo_list_cubit/models/todo_model.dart';
import 'package:todo_list_cubit/widgets/todo_drawer.dart';
import 'package:todo_list_cubit/widgets/todo_item.dart';
import 'package:todo_list_cubit/widgets/todo_header.dart';
import 'package:todo_list_cubit/widgets/empty_state.dart';

class TodoScreen extends StatefulWidget {
  @override
  _TodoScreenState createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isGridView = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: TodoDrawer(
        isGridView: _isGridView,
        onGridViewChanged: (value) => setState(() => _isGridView = value),
      ),
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      body: SafeArea(
        child: Column(
          children: [
            TodoHeader(),
            Expanded(
              child: BlocBuilder<TodoCubit, List<Todo>>(
                builder: (context, todos) {
                  if (todos.isEmpty) {
                    return EmptyState();
                  }

                  if (_isGridView) {
                    return GridView.builder(
                      padding: EdgeInsets.all(16),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1,
                      ),
                      itemCount: todos.length,
                      itemBuilder: (context, index) {
                        return TodoItem(
                          todo: todos[index],
                          isGridView: _isGridView,
                        );
                      },
                    );
                  } else {
                    return ListView.builder(
                      padding: EdgeInsets.all(16),
                      itemCount: todos.length,
                      itemBuilder: (context, index) {
                        return TodoItem(
                          todo: todos[index],
                          isGridView: _isGridView,
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
