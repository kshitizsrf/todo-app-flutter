class ToDo {
  int id;
  String todoText;
  bool isDone;

  static List<ToDo> todoList = [
    ToDo(id: 1, todoText: 'Morning Exercise', isDone: true),
    ToDo(id: 2, todoText: 'Shopping', isDone: false),
    ToDo(id: 3, todoText: 'Online shopping checklist'),
    ToDo(id: 4, todoText: 'Watch saved movies'),
    ToDo(id: 5, todoText: 'Meeting'),
    ToDo(id: 6, todoText: 'Work on apps'),
    ToDo(id: 7, todoText: 'Dinner outside'),
  ];

  ToDo({
    required this.id,
    required this.todoText,
    this.isDone = false,
  });

  static getToDos() {
    return todoList;
  }
}
