import 'package:flutter/material.dart';
import 'package:todo_app/constants/colors.dart';
import 'package:todo_app/custom_widgets/gesture_detector.dart';
import 'package:todo_app/model/todo.dart';
import 'package:todo_app/widgets/search_box.dart';
import 'package:todo_app/widgets/todo_item.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<ToDo> todoList = ToDo.getToDos();

  bool _isVisible = true;
  bool _isFocused = false;

  final _todoController = TextEditingController();

  // ignore: prefer_typing_uninitialized_variables
  // late final todoList;

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible; // Toggle visibility
    });
  }

  void _toggleFocusOn() {
    setState(() {
      _isFocused = true;
    });
  }

  void _toggleFocusOff() {
    setState(() {
      _isFocused = false;
    });
  }

  void _handleTodoCheck(ToDo todo) {
    setState(() {
      todo.isDone = !todo.isDone;
    });
  }

  void _deleteTodoItem(int id) {
    setState(() {
      todoList.removeWhere((item) => item.id == id);
    });
  }

  void _addTodoItem(String todoTitle) {
    setState(() {
      todoList.add(ToDo(id: todoList.last.id + 1, todoText: todoTitle));
    });
    _todoController.clear();
  }

  @override
  Widget build(BuildContext context) {
    // todoList = Provider.of<TodoProvider>(context).todoList;

    return CustomGestureDetector(
      child: Scaffold(
        appBar: appBar(),
        body: Stack(
          children: [todosListView(), addTodo()],
        ),
      ),
    );
  }

  Container todosListView() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                headBar(),
                for (ToDo todo in todoList)
                  TodoItem(
                    todo: todo,
                    onTodoChecked: _handleTodoCheck,
                    onDeleteItem: _deleteTodoItem,
                  )
              ],
            ),
          )
        ],
      ),
    );
  }

  Container headBar() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20, left: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Visibility(visible: _isVisible, child: heading()),
          Visibility(visible: !_isVisible, child: const SearchBox()),
          Visibility(visible: _isVisible, child: searchIcon()),
        ],
      ),
    );
  }

  Text heading() {
    return const Text(
      "All ToDos",
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  AppBar appBar() {
    return AppBar(
      toolbarHeight: 60,
      backgroundColor: appBarColor,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Icon(Icons.menu, color: blackColor, size: 30),
          profileIcon(),
        ],
      ),
    );
  }

  IconButton searchIcon() {
    return IconButton(
      onPressed: () {
        _toggleVisibility();
      },
      highlightColor: whiteColor,
      icon: const Icon(Icons.search),
    );
  }

  Container profileIcon() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        shape: BoxShape.circle,
      ),
      child: const Icon(Icons.person, color: blackColor),
    );
  }

  Align addTodo() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Row(
        children: [
          addTodoBar(),
          addTodoButton(),
        ],
      ),
    );
  }

  Container addTodoButton() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20, right: 20, top: 20),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          overlayColor: whiteColor,
          minimumSize: const Size(56, 56),
          elevation: 8,
          backgroundColor: themeColor,
        ),
        onPressed: () {
          if (_todoController.text.isNotEmpty) {
            _addTodoItem(_todoController.text);
          }
        },
        child: const Text(
          '+',
          style: TextStyle(
            fontSize: 36,
            color: whiteColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Expanded addTodoBar() {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: whiteColor,
          boxShadow: [
            BoxShadow(
              color: _isFocused ? appBarColor : Colors.grey,
              offset: const Offset(0.0, 0.0),
              blurRadius: _isFocused ? 60 : 5,
              spreadRadius: _isFocused ? 60 : 0,
            ),
          ],
          borderRadius: BorderRadius.circular(28),
        ),
        child: TextField(
          controller: _todoController,
          onTap: () {
            _toggleFocusOn();
          },
          onTapOutside: (event) {
            _toggleFocusOff();
          },
          decoration: const InputDecoration(
              hintText: 'Enter todo here', border: InputBorder.none),
        ),
      ),
    );
  }
}
