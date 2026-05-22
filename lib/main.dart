import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To Do App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const TaskListScreen(),
    );
  }
}

// =====================================
// TASK LIST SCREEN
// =====================================

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {

    List<Map<String, dynamic>> tasks = [

      {
        "id": "01",
        "title": "Market Research",
        "time": "10:00 AM",
        "status": "Done",
        "color": Colors.deepPurple,
        "statusColor": Colors.deepPurple.shade100,
      },

      {
        "id": "02",
        "title": "Competitive Analysis",
        "time": "12:00 PM",
        "status": "In Progress",
        "color": Colors.orange,
        "statusColor": Colors.orange.shade100,
      },

      {
        "id": "03",
        "title": "Create Low-fidelity Wireframe",
        "time": "07:00 PM",
        "status": "To-do",
        "color": Colors.blue,
        "statusColor": Colors.blue.shade100,
      },

      {
        "id": "04",
        "title": "How to pitch a Design Sprint",
        "time": "09:00 PM",
        "status": "To-do",
        "color": Colors.blue,
        "statusColor": Colors.blue.shade100,
      },
    ];

    return Scaffold(

      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: const Text(
          "To-Do List",

          style: TextStyle(
            color: Colors.black,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(

        padding: const EdgeInsets.all(16),

        itemCount: tasks.length,

        itemBuilder: (context, index) {

          final task = tasks[index];

          return Container(

            margin: const EdgeInsets.only(bottom: 20),

            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius:
                  BorderRadius.circular(24),

              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  blurRadius: 10,
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                  children: [

                    Text(
                      "ID: ${task["id"]}",

                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    CircleAvatar(
                      backgroundColor:
                          Colors.pink.shade100,

                      child: Icon(
                        Icons.work,
                        color: Colors.pink.shade400,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                Text(
                  task["title"],

                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                  children: [

                    Row(
                      children: [

                        Icon(
                          Icons.access_time,
                          color: Colors.deepPurple.shade300,
                        ),

                        const SizedBox(width: 8),

                        Text(
                          task["time"],

                          style: TextStyle(
                            fontSize: 18,
                            color:
                                Colors.deepPurple.shade300,
                          ),
                        ),
                      ],
                    ),

                    Container(

                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(
                        color: task["statusColor"],

                        borderRadius:
                            BorderRadius.circular(20),
                      ),

                      child: Text(
                        task["status"],

                        style: TextStyle(
                          color: task["color"],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),

      floatingActionButton:
          FloatingActionButton(

        backgroundColor: Colors.deepPurple,

        child: const Icon(Icons.add),

        onPressed: () {

          Navigator.push(
            context,

            MaterialPageRoute(
              builder: (context) =>
                  const AddTaskScreen(),
            ),
          );
        },
      ),
    );
  }
}

// =====================================
// ADD TASK SCREEN
// =====================================

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      appBar: AppBar(

        backgroundColor: Colors.white,

        elevation: 0,

        leading: IconButton(

          icon: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),

          onPressed: () {
            Navigator.pop(context);
          },
        ),

        centerTitle: true,

        title: const Text(
          "Add Task",

          style: TextStyle(
            color: Colors.black,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            Container(

              padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Row(
                children: [

                  CircleAvatar(
                    backgroundColor:
                        Colors.pink.shade100,

                    child: Icon(
                      Icons.work,
                      color: Colors.pink.shade400,
                    ),
                  ),

                  const SizedBox(width: 16),

                  const Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Text(
                        "Task Group",

                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        "Work",

                        style: TextStyle(
                          fontSize: 28,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            TextFormField(

              maxLines: 6,

              decoration: InputDecoration(

                hintText:
                    "Write task description...",

                filled: true,

                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(20),
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(20),

                  borderSide: BorderSide(
                    color: Colors.grey.shade300,
                  ),
                ),
              ),
            ),

            const Spacer(),

            SizedBox(

              width: double.infinity,

              height: 60,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.deepPurple,

                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                  ),
                ),

                onPressed: () {},

                child: const Text(
                  "Add",

                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
