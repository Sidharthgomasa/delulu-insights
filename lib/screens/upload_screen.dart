import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'loading_screen.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  static const platform = MethodChannel('delulu/filePicker');

  String? rawChat;

  Future<void> pickFile() async {
    try {
      final result = await platform.invokeMethod<String>('pickFile');
      if (result != null && result.isNotEmpty) {
        setState(() {
          rawChat = result;
        });
      }
    } catch (e) {
      debugPrint("File pick error: $e");
    }
  }

  void proceed() {
    if (rawChat == null) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LoadingScreen(rawChat: rawChat!),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text("📂", style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 12),
                  const Text(
                    "Upload your WhatsApp chat",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: pickFile,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: rawChat != null
                            ? const Color(0xFFDFF5EA)
                            : const Color(0xFFF2EAEA),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.insert_drive_file),
                          const SizedBox(width: 8),
                          Text(
                            rawChat != null
                                ? "Chat loaded 🥺"
                                : "Tap to choose file",
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: rawChat != null ? proceed : null,
                child: const Text("Continue 💗"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
