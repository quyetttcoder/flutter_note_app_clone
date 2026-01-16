import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  late Box todoBox;
  late Box doneBox;
  late TextEditingController _todoTask;
  List<String> todoLst = [];
  List<String> doneLst = [];
  bool hasText = false;

  @override
  void initState() {
    super.initState();
    todoBox = Hive.box('todos');
    doneBox = Hive.box('done');
    todoLst = todoBox.values.map((e) => e.toString()).toList();
    doneLst = doneBox.values.map((e) => e.toString()).toList();
    _todoTask = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (context) {
              _todoTask.clear();
              hasText = false;
              return StatefulBuilder(
                builder: (context, setModalState) {
                  return Container(
                    height: 200,
                    color: Colors.black54,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 20,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                style: TextButton.styleFrom(
                                  splashFactory: NoSplash.splashFactory,
                                ),
                                child: Text(
                                  "Hủy",
                                  style: TextStyle(
                                    color: Colors.amber,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                              Text(
                                "Việc cần làm mới",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextButton(
                                onPressed: hasText
                                    ? () {
                                        todoBox.add(_todoTask.text);
                                        setState(() {
                                          todoLst.add(_todoTask.text);
                                          Navigator.pop(context);
                                        });
                                      }
                                    : null,
                                style: TextButton.styleFrom(
                                  splashFactory: NoSplash.splashFactory,
                                ),
                                child: Text(
                                  "Lưu",
                                  style: TextStyle(
                                    color: hasText ? Colors.white : Colors.grey,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(15),
                          child: TextField(
                            controller: _todoTask,
                            cursorColor: Colors.amber,
                            onChanged: (value) {
                              setModalState(() {
                                hasText = value.trim().isNotEmpty;
                              });
                            },
                            decoration: InputDecoration(
                              hintText: "Việc cần làm mới",
                              hintStyle: TextStyle(color: Colors.white54),
                              filled: true,
                              fillColor: Colors.grey,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide.none,
                              ),
                              disabledBorder: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(100),
        ),
        backgroundColor: Colors.amber,
        child: Icon(Icons.add, size: 40, color: Colors.white),
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Việc cần làm",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              Text(
                "${doneLst.length} việc cần làm",
                style: TextStyle(color: Colors.white60),
              ),
              Expanded(
                child: ListView(
                  children: [
                    if (todoLst.isNotEmpty)
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: todoLst.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            color: Colors.blueGrey,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: ListTile(
                              leading: Checkbox(
                                shape: const CircleBorder(),
                                activeColor: Colors.amber,
                                checkColor: Colors.white,
                                side: const BorderSide(
                                  color: Colors.white38,
                                  width: 2,
                                ),
                                value: false,
                                onChanged: (value) {
                                  setState(() {
                                    final task = todoLst.removeAt(index);
                                    doneLst.add(task);
                                    doneBox.add(task);
                                    todoBox.deleteAt(index);
                                  });
                                },
                              ),
                              title: Text(
                                todoLst[index],
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                        },
                      ),

                    if (doneLst.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Text(
                        "Đã hoàn thành (${doneLst.length})",
                        style: const TextStyle(color: Colors.white60),
                      ),
                    ],

                    if (doneLst.isNotEmpty)
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: doneLst.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            color: Colors.blueGrey,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: ListTile(
                              leading: Checkbox(
                                value: true,
                                shape: const CircleBorder(),
                                activeColor: Colors.amber,
                                checkColor: Colors.white,
                                onChanged: (value) {
                                  setState(() {
                                    final task = doneLst.removeAt(index);
                                    todoLst.add(task);
                                  });
                                },
                              ),
                              title: Text(
                                doneLst[index],
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
