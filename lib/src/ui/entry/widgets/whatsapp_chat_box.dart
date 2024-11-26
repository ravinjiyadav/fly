import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class WhatsAppChatBox extends StatefulWidget {
  const WhatsAppChatBox({super.key});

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

  void _sendMessage() {
    final message = _controller.text.trim();
    if (message.isNotEmpty) {
      print('Sending message: $message');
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
      print('Image selected from camera: ${image.path}');
    }
  }

  Future<void> _pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      print('Image selected from gallery: ${image.path}');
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
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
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
                print("Open Photos");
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
              icon: Icons.location_on,
              label: "Location",
              onTap: () {
                _toggleAttachmentMenu();
                print("Share Location");
              },
            ),
            _buildAttachmentOption(
              icon: Icons.contact_phone,
              label: "Contact",
              onTap: () {
                _toggleAttachmentMenu();
                print("Share Contact");
              },
            ),
            _buildAttachmentOption(
              icon: Icons.insert_drive_file,
              label: "Documents",
              onTap: () {
                _toggleAttachmentMenu();
                print("Open Documents");
              },
            ),
            _buildAttachmentOption(
              icon: Icons.poll,
              label: "Poll",
              onTap: () {
                _toggleAttachmentMenu();
                print("Create Poll");
              },
            ),
            _buildAttachmentOption(
              icon: Icons.payment,
              label: "Payment",
              onTap: () {
                _toggleAttachmentMenu();
                print("Make Payment");
              },
            ),
            _buildAttachmentOption(
              icon: Icons.image,
              label: "Images",
              onTap: () {
                _toggleAttachmentMenu();
                print("Open Images");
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
    return Scaffold(
      body: Column(
        children: [
          const Expanded(
            child: Center(
              child: Text("Messages"),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            color: Colors.black12,
            child: Row(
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
                      fillColor: Colors.grey[200],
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
                    onSubmitted: (_) =>
                        _isSendButtonEnabled ? _sendMessage() : null,
                  ),
                ),
                if (!_isSendButtonEnabled)
                  IconButton(
                    icon: const Icon(
                      Icons.camera_alt,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      _pickImageFromCamera();
                    },
                  ),
                IconButton(
                  icon: Icon(
                    _isSendButtonEnabled ? Icons.send : Icons.mic,
                    color: _isSendButtonEnabled ? Colors.blue : Colors.grey,
                  ),
                  onPressed: _isSendButtonEnabled ? _sendMessage : () {},
                ),
              ],
            ),
          ),
          if (_isAttachmentMenuVisible) _buildAttachmentMenu(),
        ],
      ),
    );
  }
}
