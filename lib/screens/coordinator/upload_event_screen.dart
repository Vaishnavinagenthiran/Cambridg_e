import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class UploadEventScreen extends StatefulWidget {
  final String dept;
  const UploadEventScreen({super.key, required this.dept});

  @override
  State<UploadEventScreen> createState() => _UploadEventScreenState();
}

class _UploadEventScreenState extends State<UploadEventScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _venueController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _linkController = TextEditingController();

  File? _selectedImage;
  bool _isUploading = false;

  // Function to pick image and compress it for storage efficiency
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50, // Keeps file size low
    );
    
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _submitEvent() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select an event poster")),
      );
      return;
    }

    setState(() => _isUploading = true);

    try {
      // 1. Upload Poster to Firebase Storage
      String fileName = 'poster_${DateTime.now().millisecondsSinceEpoch}.jpg';
      Reference ref = FirebaseStorage.instance.ref().child('posters/$fileName');
      await ref.putFile(_selectedImage!);
      String imageUrl = await ref.getDownloadURL();

      // 2. Save all details to Firestore
      await FirebaseFirestore.instance.collection('events').add({
        'title': _titleController.text.trim(),
        'venue': _venueController.text.trim(),
        'date': _dateController.text.trim(),
        'regLink': _linkController.text.trim(), // The registration link
        'posterUrl': imageUrl,
        'department': widget.dept,
        'status': 'pending', // Requires Faculty approval
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Event submitted for approval!")),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Upload failed: $e")),
      );
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Event")),
      body: _isUploading 
        ? const Center(child: CircularProgressIndicator())
        : SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Poster Picker UI
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF003366), style: BorderStyle.solid),
                      ),
                      child: _selectedImage != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(_selectedImage!, fit: BoxFit.cover),
                            )
                          : const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_a_photo, size: 40, color: Color(0xFF003366)),
                                SizedBox(height: 10),
                                Text("Add Event Poster", style: TextStyle(color: Color(0xFF003366))),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: 25),
                  
                  _buildField(_titleController, "Event Name", Icons.event),
                  const SizedBox(height: 15),
                  _buildField(_venueController, "Venue", Icons.location_on),
                  const SizedBox(height: 15),
                  _buildField(_dateController, "Event Date", Icons.calendar_month),
                  const SizedBox(height: 15),
                  _buildField(
                    _linkController, 
                    "Registration Link", 
                    Icons.link, 
                    hint: "Google Form or Website link",
                  ),
                  
                  const SizedBox(height: 35),
                  
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF003366),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: _submitEvent,
                      child: const Text(
                        "SUBMIT FOR APPROVAL", 
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  Widget _buildField(TextEditingController controller, String label, IconData icon, {String? hint}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: const Color(0xFF003366)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (val) => val == null || val.isEmpty ? "Required field" : null,
    );
  }
}