import 'package:flutter/material.dart';
import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:eTemplatePad/app/config/tag_types.dart';
import 'package:eTemplatePad/screens/home/home.controller.dart';
import 'package:eTemplatePad/screens/upload/upload.controller.dart';
import 'package:get/get.dart';

class Upload extends StatefulWidget {
  const Upload({super.key});

  @override
  State<Upload> createState() => _UploadState();
}

class _UploadState extends State<Upload> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _urlController = TextEditingController();

  // Using GetX controller
  final UploadController _uploadController = Get.put(UploadController());
  final _customTagController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _urlController.dispose();
    _customTagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(100.0),
        child: Container(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
          decoration: BoxDecoration(
            color: ColorsConfig.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 10.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Upload',
                      style: TextStyle(
                        color: ColorsConfig.darkBlue,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                        children: [
                          TextSpan(
                            text: 'Document',
                            style: TextStyle(color: ColorsConfig.darkBlue),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('Document Title'),
                _buildTextField(
                  controller: _titleController,
                  hintText: 'Enter document title',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 24),

                _buildSectionTitle('Document Description'),
                _buildTextField(
                  controller: _descriptionController,
                  hintText: 'Enter document description',
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a description';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 24),

                _buildSectionTitle('Document URL'),
                _buildTextField(
                  controller: _urlController,
                  hintText: 'Enter document URL (Google Docs, Sheets, etc.)',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a URL';
                    }
                    if (!Uri.parse(value).isAbsolute) {
                      return 'Please enter a valid URL';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 24),

                _buildSectionTitle('Tags'),
                _buildTagSelector(),
                SizedBox(height: 10),
                _buildSelectedTagsChips(),
                SizedBox(height: 40),

                _buildUploadButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    required String? Function(String?) validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[400]),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      validator: validator,
    );
  }

  Widget _buildTagSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Obx(
                  () => DropdownButton<String>(
                    isExpanded: true,
                    underline: SizedBox(), // Remove underline
                    value: _uploadController.selectedTag.value,
                    items: _uploadController.availableTags.map((String tag) {
                      return DropdownMenuItem<String>(
                        value: tag,
                        child: Text(tag),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        _uploadController.setSelectedTag(newValue);
                      }
                    },
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.add_circle, color: ColorsConfig.darkBlue),
                onPressed: () {
                  _showAddCustomTagDialog();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Display the selected tags as chips
  Widget _buildSelectedTagsChips() {
    return Obx(() {
      if (_uploadController.selectedTags.isEmpty) {
        return Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text('No tags selected', style: TextStyle(color: Colors.grey)),
        );
      }

      return Wrap(
        spacing: 8.0,
        runSpacing: 4.0,
        children: _uploadController.selectedTags.map((tag) {
          return Chip(
            label: Text(tag),
            deleteIcon: Icon(Icons.close, size: 16),
            onDeleted: () {
              _uploadController.removeTag(tag);
            },
            backgroundColor: Colors.grey[200],
            labelStyle: TextStyle(color: ColorsConfig.darkBlue),
          );
        }).toList(),
      );
    });
  }

  // Show dialog to add a custom tag
  void _showAddCustomTagDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add Custom Tag'),
          content: TextField(
            controller: _customTagController,
            decoration: InputDecoration(
              hintText: 'Enter a custom tag',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('CANCEL'),
            ),
            TextButton(
              onPressed: () {
                if (_customTagController.text.isNotEmpty) {
                  _uploadController.setSelectedTag(_customTagController.text);
                  _customTagController.clear();
                  Navigator.of(context).pop();
                }
              },
              child: Text('ADD'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildUploadButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // Process form data
            _handleUpload();
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorsConfig.darkBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          'Upload Document',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  void _handleUpload() async {
    if (_uploadController.selectedTags.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select at least one tag'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Use the controller to upload the document
    final success = await _uploadController.uploadDocument(
      title: _titleController.text,
      url: _urlController.text,
      description: _descriptionController.text,
    );

    if (success) {
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Document uploaded successfully'),
          backgroundColor: Colors.green,
        ),
      );

      // Clear the form
      _titleController.clear();
      _descriptionController.clear();
      _urlController.clear();
      _uploadController.selectedTags.clear();
      _uploadController.setSelectedTag('Template');

      // Refresh home screen documents
      if (Get.isRegistered<HomeController>()) {
        Get.find<HomeController>().fetchDocuments();
      }
    } else {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${_uploadController.error.value}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
