import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo25/providers/dark_mode_provider.dart';
import 'package:todo25/providers/task_provider.dart';
import 'package:todo25/widgets/add_new_task_dialog.dart';
import 'package:todo25/widgets/task_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  int selectedIndex = 0;
  late AnimationController _fabController;
  late Animation<double> _fabAnimation;

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fabAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fabController,
      curve: Curves.elasticOut,
    ));
    _fabController.forward();
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, _) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              'My Tasks',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              AnimatedBuilder(
                animation: _fabAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _fabAnimation.value,
                    child: Consumer<DarkModeProvider>(
                      builder: (context, darkModeProvider, _) {
                        return IconButton(
                          onPressed: () {
                            darkModeProvider.switchMode();
                          },
                          icon: Icon(
                            darkModeProvider.isDark ? Icons.light_mode : Icons.dark_mode,
                          ),
                          tooltip: darkModeProvider.isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
          floatingActionButton: AnimatedBuilder(
            animation: _fabAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _fabAnimation.value,
                child: FloatingActionButton.extended(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => const AddNewTaskDialog(),
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add Task'),
                ),
              );
            },
          ),
          body: DefaultTabController(
            length: 2,
            child: SafeArea(
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 15,
                          offset: const Offset(0, 4),
                          spreadRadius: 0,
                        ),
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: TabBar(
                      onTap: (v) {
                        setState(() {
                          selectedIndex = v;
                        });
                      },
                      tabs: const [
                        Tab(text: "DONE"),
                        Tab(text: "WAITING"),
                      ],
                    ),
                  ),
                  Expanded(
                    child: taskProvider.isLoading
                        ? const Center(
                            child: CircularProgressIndicator(),
                          )
                        : taskProvider.tasks.isEmpty
                            ? Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.task_alt,
                                      size: 80,
                                      color: Colors.grey.withValues(alpha: 0.5),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'No tasks yet',
                                      style: GoogleFonts.poppins(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Tap the + button to add your first task',
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                        : RefreshIndicator(
                            onRefresh: () async {
                              await taskProvider.refreshTasks();
                            },
                            child: ListView.builder(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              itemCount: taskProvider.tasks.length,
                              itemBuilder: (context, index) {
                                return selectedIndex == 0 && taskProvider.tasks[index].isCompleted
                                    ? TaskCard(
                                        taskModel: taskProvider.tasks[index],
                                        onSwitch: () async {
                                          await taskProvider.switchTaskStatus(taskProvider.tasks[index]);
                                        },
                                      )
                                    : selectedIndex == 1 && !taskProvider.tasks[index].isCompleted
                                        ? TaskCard(
                                            taskModel: taskProvider.tasks[index],
                                            onSwitch: () async {
                                              await taskProvider.switchTaskStatus(taskProvider.tasks[index]);
                                            },
                                          )
                                        : const SizedBox();
                              },
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
