// ignore_for_file: prefer_typing_uninitialized_variables

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:todo_app/constants/colors.dart';
import 'package:todo_app/model/todo.dart';

// ignore: must_be_immutable
class TodoItem extends StatefulWidget {
  final ToDo todo;
  final onTodoChecked;
  final onDeleteItem;

  const TodoItem({
    super.key,
    required this.todo,
    this.onTodoChecked,
    this.onDeleteItem,
  });

  @override
  State<TodoItem> createState() => _TodoItemState();
}

class _TodoItemState extends State<TodoItem> {
  bool _delBtnVisibility = false;

  void _showDelButton() {
    setState(() {
      _delBtnVisibility = !_delBtnVisibility;
    });

    Timer(const Duration(seconds: 2), () {
      setState(() {
        _delBtnVisibility = !_delBtnVisibility;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onLongPress: () {
          _showDelButton();
        },
        child: ListTile(
          hoverColor: appBarColor,
          splashColor: appBarColor,
          onTap: () {
            widget.onTodoChecked(widget.todo);
          },
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          tileColor: whiteColor,
          leading: checkBox(),
          title: todoTitle(),
          trailing: Visibility(
            visible: _delBtnVisibility,
            child: deleteButton(),
          ),
        ),
      ),
    );
  }

  Text todoTitle() {
    return Text(
      widget.todo.todoText,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: blackColor,
        decoration: widget.todo.isDone == true
            ? TextDecoration.lineThrough
            : TextDecoration.none,
      ),
    );
  }

  IconButton checkBox() {
    return IconButton(
      onPressed: () {
        widget.onTodoChecked(widget.todo);
      },
      icon: widget.todo.isDone == true
          ? const Icon(Icons.check_box)
          : const Icon(Icons.check_box_outline_blank),
      color: themeColor,
    );
  }

  Container deleteButton() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        border: Border.all(width: 1.5, color: deleteColor),
        borderRadius: BorderRadius.circular(16),
        color: whiteColor,
      ),
      child: IconButton(
        padding: const EdgeInsets.all(0),
        highlightColor: lightRedColor,
        onPressed: () {
          widget.onDeleteItem(widget.todo.id);
        },
        icon: const Icon(
          size: 20,
          Icons.delete_outline,
          color: deleteColor,
        ),
      ),
    );
  }
}
