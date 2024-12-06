import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskit/src/branding/widgets/sheet_appbar.dart';
import 'package:taskit/src/data/models/tag/tag.dart';
import 'package:taskit/src/localization/store/localization_extension.dart';
import 'package:taskit/src/localization/store/string_key.dart';
import 'package:taskit/src/providers/notifiers/tags_notifier.dart';

class TagScreen extends ConsumerWidget {
  TextEditingController tagController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tags = ref.watch(tagsProvider);
    final tagsNotifier = ref.read(tagsProvider.notifier);

    return Scaffold(
      appBar: SheetAppbar(
        title: StringKey.titleTags.tr(),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              onPressed: () {
                showAddEditDialog(context, tagsNotifier, false, 0);
              },
              icon: const Icon(Icons.add),
              label: const Text("Create New Tag"),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tags.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        color: Colors.red,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Text(
                          tags[index].label,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, size: 25),
                        onPressed: () {
                          tagsNotifier.removeTag(index);
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit, size: 25),
                        onPressed: () {
                          tagController.text = tags[index]
                              .label; // Populate the text field with the current text

                          showAddEditDialog(context, tagsNotifier, true, index);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void showAddEditDialog(
      BuildContext context, TagsNotifier tagsNotifier, bool isEdit, int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(isEdit ? "Edit Tag" : "Add New Tag"),
          content: TextField(
            controller: tagController,
            decoration: const InputDecoration(
              hintText: "Enter tag",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (tagController.text.isNotEmpty) {
                  if (isEdit) {
                    tagsNotifier.updateTag(index, tagController.text);
                  } else {
                    tagsNotifier.addTag(
                      Tag(
                          id: DateTime.now().millisecondsSinceEpoch,
                          label: tagController.text),
                    );
                  }

                  tagController.clear();
                }
                Navigator.of(context).pop();
              },
              child: Text(isEdit ? "Update" : "Addkk"),
            ),
          ],
        );
      },
    );
  }
}
