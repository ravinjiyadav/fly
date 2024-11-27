import 'package:flutter/material.dart';

class LabelsScreen extends StatefulWidget {
  const LabelsScreen({super.key});

  @override
  State<LabelsScreen> createState() => _LabelsScreenState();
}

class _LabelsScreenState extends State<LabelsScreen> {
  List<String> itemList = ["First", "Second", "Third", "Fourth"];
  bool isEditing = false;
  int? editingIndex;
  TextEditingController editingController = TextEditingController();
  TextEditingController newLabelController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Labels screen"),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text("Add New Label"),
                      content: TextField(
                        controller: newLabelController,
                        decoration: const InputDecoration(
                          hintText: "Enter label",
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
                            setState(() {
                              if (newLabelController.text.isNotEmpty) {
                                itemList.add(newLabelController.text);
                                newLabelController.clear();
                              }
                              Navigator.of(context).pop();
                            });
                          },
                          child: const Text("Add"),
                        ),
                      ],
                    );
                  },
                );
              },
              icon: const Icon(Icons.add),
              label: const Text("Create New Label"),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: itemList.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: isEditing && editingIndex == index
                      ? TextField(
                          controller: editingController,
                          decoration: InputDecoration(
                            hintText: "Edit item",
                            border: const OutlineInputBorder(),
                            prefixIcon: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                setState(() {
                                  itemList.removeAt(index);
                                  isEditing = false; // Exit editing mode
                                  editingController.clear();
                                });
                              },
                            ),
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.check),
                              onPressed: () {
                                setState(() {
                                  itemList[index] = editingController
                                      .text; // Save the edited text
                                  isEditing = false; // Exit editing mode
                                  editingController
                                      .clear(); // Clear the controller
                                });
                              },
                            ),
                          ),
                        )
                      : Row(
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
                                itemList[index],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit, size: 25),
                              onPressed: () {
                                setState(() {
                                  editingIndex =
                                      index; // Set the index being edited
                                  isEditing = true; // Enable editing mode
                                  editingController.text = itemList[
                                      index]; // Populate the text field with the current text
                                });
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
}
