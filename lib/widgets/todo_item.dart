import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list_cubit/cubit/cubit/todo_cubit.dart';
import 'package:todo_list_cubit/models/todo_model.dart';
import 'package:todo_list_cubit/screens/edit_todo_screen.dart';

class TodoItem extends StatelessWidget {
  final Todo todo;
  final bool isGridView;

  const TodoItem({
    super.key,
    required this.todo,
    required this.isGridView,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      margin: isGridView ? EdgeInsets.zero : EdgeInsets.only(bottom: 12),
      child: Dismissible(
        key: Key(todo.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(Icons.delete, color: Colors.white),
        ),
        confirmDismiss: (direction) async {
          return await _showDeleteConfirmation(context);
        },
        onDismissed: (direction) {
          context.read<TodoCubit>().deleteTodo(todo.id);
          _showUndoSnackBar(context);
        },
        child: _buildTodoCard(context),
      ),
    );
  }

  Widget _buildTodoCard(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: todo.isCompleted
                ? Colors.transparent
                : Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => EditTodoScreen(todo: todo),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: isGridView
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildCheckIcon(context),
                        const SizedBox(height: 8),
                        _buildTodoTitle(context),
                      ],
                    ),
                  )
                : Row(
                    children: [
                      _buildCheckIcon(context),
                      SizedBox(width: 16),
                      Expanded(child: _buildTodoTitle(context)),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckIcon(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<TodoCubit>().toggleTodo(todo.id),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: todo.isCompleted ? Colors.green[400] : Colors.transparent,
          border: Border.all(
            color: todo.isCompleted
                ? Colors.green[400]!
                : Theme.of(context).colorScheme.outlineVariant,
            width: 2,
          ),
        ),
        child: todo.isCompleted
            ? Icon(
                Icons.check,
                size: 16,
                color: Colors.white,
              )
            : null,
      ),
    );
  }

  Widget _buildTodoTitle(BuildContext context) {
    return AnimatedDefaultTextStyle(
      duration: Duration(milliseconds: 200),
      style: TextStyle(
        fontSize: isGridView ? 16 : 20,
        color: todo.isCompleted
            ? Theme.of(context).colorScheme.onSurfaceVariant
            : Theme.of(context).colorScheme.onSurface,
        decoration:
            todo.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
        fontFamily: Theme.of(context).textTheme.bodyLarge?.fontFamily,
      ),
      child: Text(
        todo.title,
        textAlign: isGridView ? TextAlign.center : TextAlign.start,
        maxLines: isGridView ? 3 : null,
        overflow: isGridView ? TextOverflow.ellipsis : null,
      ),
    );
  }

  Future<bool> _showDeleteConfirmation(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Delete Task?'),
          content: Text('Are you sure you want to delete "${todo.title}"?'),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(false),
            ),
            TextButton(
              child: Text('Delete', style: TextStyle(color: Colors.red)),
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ],
        );
      },
    );
    return result ?? false;
  }

  void _showUndoSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Task deleted'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {
            context.read<TodoCubit>().addTodo(todo.title);
          },
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }
}
