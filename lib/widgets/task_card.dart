import 'package:flutter/material.dart';
import 'package:todo25/models/task_model.dart';
import 'package:provider/provider.dart';
import 'package:todo25/providers/dark_mode_provider.dart';
import 'package:todo25/widgets/delete_dialog.dart';
import 'package:google_fonts/google_fonts.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({super.key, required this.taskModel, required this.onSwitch});
  final TaskModel taskModel;
  final Function onSwitch;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));

    _slideController.forward();
    _scaleController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DarkModeProvider>(
      builder: (context, mode, _) {
        return SlideTransition(
          position: _slideAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  color: widget.taskModel.isCompleted 
                      ? (mode.isDark ? Colors.green.withValues(alpha: 0.1) : Colors.green.withValues(alpha: 0.05))
                      : (mode.isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: widget.taskModel.isCompleted 
                        ? Colors.green.withValues(alpha: 0.3)
                        : (mode.isDark ? Colors.white.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.2)),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              widget.taskModel.title,
                              style: GoogleFonts.poppins(
                                color: mode.isDark ? Colors.white : Colors.black87,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                decoration: widget.taskModel.isCompleted
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                decorationColor: widget.taskModel.isCompleted 
                                    ? Colors.green 
                                    : (mode.isDark ? Colors.white : Colors.black87),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            child: Checkbox(
                              value: widget.taskModel.isCompleted,
                              onChanged: (v) {
                                widget.onSwitch();
                              },
                              activeColor: Colors.green,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.taskModel.subTitle,
                        style: GoogleFonts.poppins(
                          color: mode.isDark ? Colors.white70 : Colors.black54,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          decoration: widget.taskModel.isCompleted
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          decorationColor: widget.taskModel.isCompleted 
                              ? Colors.green 
                              : (mode.isDark ? Colors.white70 : Colors.black54),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: widget.taskModel.isCompleted 
                                  ? Colors.green.withValues(alpha: 0.1)
                                  : (mode.isDark ? Colors.blue.withValues(alpha: 0.1) : Colors.blue.withValues(alpha: 0.05)),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              widget.taskModel.createdAt
                                  .substring(0, 10)
                                  .replaceAll("-", "/"),
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                color: widget.taskModel.isCompleted 
                                    ? Colors.green 
                                    : (mode.isDark ? Colors.blue : Colors.blue.shade700),
                                fontSize: 12,
                              ),
                            ),
                          ),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            child: IconButton(
                              onPressed: () {
                                showDialog(
                                  context: context, 
                                  builder: (context) => DeleteDialog(taskModel: widget.taskModel),
                                );
                              },
                              icon: Icon(
                                Icons.delete_outline,
                                color: mode.isDark ? Colors.red.shade300 : Colors.red.shade600,
                                size: 20,
                              ),
                              style: IconButton.styleFrom(
                                backgroundColor: mode.isDark 
                                    ? Colors.red.withValues(alpha: 0.1) 
                                    : Colors.red.withValues(alpha: 0.05),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
