import 'package:codex_01_client/codex_01_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../core/category_style.dart';
import '../core/restore_theme.dart';

/// Result returned from [showCompleteTaskDialog].
class CompleteTaskResult {
  const CompleteTaskResult({required this.impactAmount, this.note});

  final int impactAmount;
  final String? note;
}

/// Shows the room code + QR code so volunteers can join from their phones.
Future<void> showShareRoomDialog(
  BuildContext context, {
  required MissionRoom room,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: RestoreColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      title: const Text(
        'Invite Crew to Mission',
        style: TextStyle(fontWeight: FontWeight.w800),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            room.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: RestoreColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: RestoreColors.border),
            ),
            child: QrImageView(
              data: room.joinCode,
              version: QrVersions.auto,
              size: 170,
              backgroundColor: Colors.white,
              eyeStyle: const QrEyeStyle(
                eyeShape: QrEyeShape.square,
                color: RestoreColors.primaryDark,
              ),
              dataModuleStyle: const QrDataModuleStyle(
                dataModuleShape: QrDataModuleShape.square,
                color: RestoreColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: RestoreColors.primarySoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              room.joinCode,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                letterSpacing: 6,
                color: RestoreColors.primaryDark,
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Signed-in volunteers can tap this mission on the Missions Hub or enter the code.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              color: RestoreColors.textSecondary,
            ),
          ),
        ],
      ),
      actions: [
        OutlinedButton.icon(
          onPressed: () {
            Clipboard.setData(ClipboardData(text: room.joinCode));
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Copied room code ${room.joinCode}')),
            );
          },
          icon: const Icon(Icons.copy_rounded, size: 17),
          label: const Text('Copy Code'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Done'),
        ),
      ],
    ),
  );
}

/// Prompts the volunteer to confirm/adjust impact count and add an optional
/// conservation field note.
Future<CompleteTaskResult?> showCompleteTaskDialog(
  BuildContext context, {
  required ConservationTask task,
}) {
  var amount = task.targetCount;
  final controller = TextEditingController(text: '${task.targetCount}');
  final noteController = TextEditingController();

  return showDialog<CompleteTaskResult>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        backgroundColor: RestoreColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: const Text(
          'Log Impact & Complete',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        content: SingleChildScrollView(
          child: SizedBox(
            width: 380,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: RestoreColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'How many ${task.unit} did you restore in ${task.zoneName}?',
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: RestoreColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    IconButton.outlined(
                      onPressed: amount > 1
                          ? () {
                              setState(() {
                                amount--;
                                controller.text = '$amount';
                              });
                            }
                          : null,
                      icon: const Icon(Icons.remove_rounded),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: controller,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        onChanged: (value) {
                          final parsed = int.tryParse(value.trim());
                          if (parsed != null && parsed > 0) {
                            setState(() => amount = parsed);
                          }
                        },
                        decoration: InputDecoration(suffixText: task.unit),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.outlined(
                      onPressed: () {
                        setState(() {
                          amount++;
                          controller.text = '$amount';
                        });
                      },
                      icon: const Icon(Icons.add_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: noteController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Field Observation Note (optional)',
                    hintText: 'e.g. Added dry leaf mulch; soil looks healthy',
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            onPressed: () {
              final parsed = int.tryParse(controller.text.trim()) ?? amount;
              Navigator.of(context).pop(
                CompleteTaskResult(
                  impactAmount: parsed > 0 ? parsed : 1,
                  note: noteController.text.trim(),
                ),
              );
            },
            icon: const Icon(Icons.check_circle_outline_rounded, size: 18),
            label: const Text('Save Impact'),
          ),
        ],
      ),
    ),
  );
}

/// Payload returned by [showAddTaskDialog].
class NewTaskDraft {
  const NewTaskDraft({
    required this.zoneName,
    required this.title,
    required this.description,
    required this.category,
    required this.targetCount,
    required this.unit,
  });

  final String zoneName;
  final String title;
  final String description;
  final TaskCategory category;
  final int targetCount;
  final String unit;
}

/// Lets the mission host add a custom conservation zone task.
Future<NewTaskDraft?> showAddTaskDialog(BuildContext context) {
  final zoneController = TextEditingController(text: 'Zone F · East Grove');
  final titleController = TextEditingController();
  final descController = TextEditingController();
  final targetController = TextEditingController(text: '10');
  var selectedCategory = TaskCategory.waterSaplings;
  final unitController = TextEditingController(
    text: CategoryStyle.of(selectedCategory).defaultUnit,
  );

  return showDialog<NewTaskDraft>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        backgroundColor: RestoreColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: const Text(
          'Add Conservation Task',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        content: SingleChildScrollView(
          child: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<TaskCategory>(
                  initialValue: selectedCategory,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: TaskCategory.values.map((cat) {
                    final style = CategoryStyle.of(cat);
                    return DropdownMenuItem(
                      value: cat,
                      child: Row(
                        children: [
                          Icon(style.icon, size: 18, color: style.color),
                          const SizedBox(width: 8),
                          Text(style.label),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (cat) {
                    if (cat == null) return;
                    setState(() {
                      selectedCategory = cat;
                      unitController.text = CategoryStyle.of(cat).defaultUnit;
                    });
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: zoneController,
                  decoration: const InputDecoration(labelText: 'Zone Name'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Task Title',
                    hintText: 'e.g. Plant & water 10 shade saplings',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Guidance (optional)',
                    hintText: 'How to preserve or safely clear this zone',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: targetController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Target'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: unitController,
                        decoration: const InputDecoration(labelText: 'Unit'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final title = titleController.text.trim();
              final zone = zoneController.text.trim();
              final unit = unitController.text.trim();
              final target = int.tryParse(targetController.text.trim()) ?? 0;
              if (title.isEmpty ||
                  zone.isEmpty ||
                  unit.isEmpty ||
                  target <= 0) {
                return;
              }
              Navigator.of(context).pop(
                NewTaskDraft(
                  zoneName: zone,
                  title: title,
                  description: descController.text.trim(),
                  category: selectedCategory,
                  targetCount: target,
                  unit: unit,
                ),
              );
            },
            child: const Text('Add Task'),
          ),
        ],
      ),
    ),
  );
}
