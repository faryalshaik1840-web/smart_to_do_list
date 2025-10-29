import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';

class CreateActionScreen extends StatefulWidget {
  @override
  _CreateActionScreenState createState() => _CreateActionScreenState();
}

class _CreateActionScreenState extends State<CreateActionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  DateTime? _reminderTime;
  TaskCategory _category = TaskCategory.other;
  bool _isEditing = false;
  String? _editingId;
  bool _didInit = false;

  @override
  Widget build(BuildContext context) {
    // Read optional task argument once to support editing
    if (!_didInit) {
      final arg = ModalRoute.of(context)?.settings.arguments;
      if (arg is Task) {
        _isEditing = true;
        _editingId = arg.id;
        _titleController.text = arg.title;
        _descController.text = arg.description;
        _reminderTime = arg.reminderTime;
        _category = arg.category;
      }
      _didInit = true;
    }
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Task'),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.blue.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: 'Title',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    prefixIcon: Icon(Icons.title, color: Colors.blue),
                  ),
                  validator: (value) => value!.isEmpty ? 'Enter a title' : null,
                ),
                SizedBox(height: 16),
                TextFormField(
                  controller: _descController,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    prefixIcon: Icon(Icons.description, color: Colors.green),
                  ),
                  maxLines: 3,
                ),
                SizedBox(height: 16),
                DropdownButtonFormField<TaskCategory>(
                  value: _category,
                  items: TaskCategory.values.map((cat) => DropdownMenuItem(
                    value: cat,
                    child: Row(
                      children: [
                        Icon(
                          cat == TaskCategory.work ? Icons.work : cat == TaskCategory.personal ? Icons.person : Icons.star,
                          color: cat == TaskCategory.work ? Colors.blue : cat == TaskCategory.personal ? Colors.green : Colors.orange,
                        ),
                        SizedBox(width: 8),
                        Text(cat.toString().split('.').last.toUpperCase()),
                      ],
                    ),
                  )).toList(),
                  onChanged: (value) => setState(() => _category = value!),
                  decoration: InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton.icon(
                  icon: Icon(Icons.calendar_today, color: Colors.white),
                  label: Text(_reminderTime == null ? 'Set Reminder' : 'Reminder: ${_reminderTime!.toLocal()}'),
                  onPressed: () async {
                    final picked = await showDateTimePicker(context);
                    setState(() => _reminderTime = picked);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple.shade600,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (_isEditing && _editingId != null) {
                        final updated = Task(
                          id: _editingId!,
                          title: _titleController.text,
                          description: _descController.text,
                          reminderTime: _reminderTime,
                          category: _category,
                        );
                        Provider.of<TaskProvider>(context, listen: false).updateTask(_editingId!, updated);
                      } else {
                        final task = Task(
                          id: Uuid().v4(),
                          title: _titleController.text,
                          description: _descController.text,
                          reminderTime: _reminderTime,
                          category: _category,
                        );
                        Provider.of<TaskProvider>(context, listen: false).addTask(task);
                      }
                      Navigator.pop(context);
                    }
                  },
                  child: Text(_isEditing ? 'Update Task' : 'Save Task'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<DateTime?> showDateTimePicker(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (time != null) {
        return DateTime(date.year, date.month, date.day, time.hour, time.minute);
      }
    }
    return null;
  }
}