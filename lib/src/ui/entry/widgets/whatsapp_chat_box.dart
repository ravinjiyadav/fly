import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskit/src/data/models/interaction/chat_message.dart';
import 'package:taskit/src/logger/dc_logger.dart';
import 'package:taskit/src/providers/notifiers/chat_notifier.dart';

class WhatsAppChatBox extends StatefulWidget {
  final ChatNotifier chatsNotifier;

  const WhatsAppChatBox(this.chatsNotifier);

  @override
  State<WhatsAppChatBox> createState() => _WhatsAppChatBoxState();
}

class _WhatsAppChatBoxState extends State<WhatsAppChatBox>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  bool _isSendButtonEnabled = false;
  bool _isAttachmentMenuVisible = false;
  late AnimationController _animationController;

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _isSendButtonEnabled = _controller.text.trim().isNotEmpty;
    });
  }

  void _sendMessage(ChatNotifier chatsNotifier) {
    final message = _controller.text.trim();
    if (message.isNotEmpty) {
      logD('Sending message: $message');

      chatsNotifier.addChat(
        ChatMessage(
            id: 1, text: message, createdAt: DateTime.now(), author: true),
      );
      _controller.clear();
    }
  }

  void _toggleAttachmentMenu() {
    FocusScope.of(context).unfocus();
    setState(() {
      _isAttachmentMenuVisible = !_isAttachmentMenuVisible;
      if (_isAttachmentMenuVisible) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  Future<void> _pickImageFromCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      logD('Image selected from camera: ${image.path}');

      widget.chatsNotifier.addChat(ChatMessage(
          id: 1,
          text: "",
          createdAt: DateTime.now(),
          author: false,
          imageUrl: image.path));
    }
  }

  Future<void> _pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      logD('Image selected from galleryyy: ${image.path}');

      widget.chatsNotifier.addChat(ChatMessage(
          id: 1,
          text: "",
          createdAt: DateTime.now(),
          author: false,
          imageUrl: image.path));
    }
  }

  Future<void> pickDocument() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt'], // Allowed file types
      );

      if (result != null && result.files.isNotEmpty) {
        final file = result.files.first;

        String? selectedFilePath = file.path;

        // Handle the selected file
        logD('Selected File: ${file.name}');
        logD('File Path: ${file.path}');

        widget.chatsNotifier.addChat(ChatMessage(
          id: 1,
          text: "",
          createdAt: DateTime.now(),
          author: true,
          doc: selectedFilePath,
        ));
      } else {
        // User canceled the picker
        logD('No file selected');
      }
    } catch (e) {
      logD('Error picking document: $e');
    }
  }

  Widget _buildAttachmentMenu() {
    return SizeTransition(
      sizeFactor: CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
      child: Container(
        color: Colors.black12,
        padding:
            const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 16),
        child: GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, // Four items per row
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          children: [
            _buildAttachmentOption(
              icon: Icons.photo,
              label: "Photos",
              onTap: () {
                _toggleAttachmentMenu();
                _pickImageFromGallery();
              },
            ),
            _buildAttachmentOption(
              icon: Icons.camera_alt,
              label: "Camera",
              onTap: () {
                _toggleAttachmentMenu();
                _pickImageFromCamera();
              },
            ),
            _buildAttachmentOption(
              icon: Icons.insert_drive_file,
              label: "Documents",
              onTap: () {
                _toggleAttachmentMenu();
                pickDocument();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttachmentOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.blue.shade50,
            child: Icon(icon, size: 28, color: Colors.blue),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: _toggleAttachmentMenu,
            ),
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  isDense: true,
                  hintText: "Type a message...",
                  filled: true,
                  fillColor: Colors.grey[300],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(
                      color: Colors.blue,
                      width: 2.0,
                    ),
                  ),
                ),
                textInputAction: TextInputAction.send,
                onTap: () {
                  _isAttachmentMenuVisible = false;
                  setState(() {});
                },
                onSubmitted: (_) => _isSendButtonEnabled
                    ? _sendMessage(widget.chatsNotifier)
                    : null,
              ),
            ),
            if (!_isSendButtonEnabled)
              IconButton(
                icon: const Icon(
                  Icons.camera_alt,
                ),
                onPressed: () {
                  _pickImageFromCamera();
                },
              ),
            IconButton(
              icon: Icon(
                _isSendButtonEnabled ? Icons.send : Icons.mic,
                color: _isSendButtonEnabled ? Colors.blue : null,
              ),
              onPressed: _isSendButtonEnabled
                  ? () {
                      _sendMessage(widget.chatsNotifier);
                    }
                  : () {},
            ),
          ],
        ),
        Gap(10),
        if (_isAttachmentMenuVisible) _buildAttachmentMenu(),
      ],
    );
  }
}
