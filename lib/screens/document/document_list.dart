import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:eTemplatePad/app/config/images.config.dart';
import 'package:eTemplatePad/screens/document/document_viewer.dart';
import 'package:eTemplatePad/shared/models/document.model.dart';
import 'package:eTemplatePad/widgets/cards/document.card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

class DocumentListScreen extends StatelessWidget {
  final String title;
  final String category;
  final List<Document> documents;

  const DocumentListScreen({
    Key? key,
    required this.title,
    required this.category,
    required this.documents,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(
            color: ColorsConfig.darkBlue,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ColorsConfig.darkBlue),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: documents.isEmpty
          ? _buildEmptyState(category)
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: documents.length,
              itemBuilder: (context, index) {
                final doc = documents[index];
                final isTemplate = doc.tags.contains('Template');

                // Get icon based on document type
                String? documentIcon;
                if (doc.tags.contains('Template')) {
                  documentIcon = ImagesConfig.dict_logo;
                } else if (doc.tags.contains('Memorandum')) {
                  documentIcon = ImagesConfig.dict_circle_logo;
                } else {
                  documentIcon = ImagesConfig.dict_circle_logo;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: DocumentCard(
                    title: doc.title,
                    description: doc.description,
                    documentIcon: documentIcon,
                    isTemplate: isTemplate,
                    tag: isTemplate
                        ? 'Template'
                        : doc.tags.isNotEmpty
                        ? doc.tags.first
                        : 'Document',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DocumentViewer(
                            title: doc.title,
                            description: doc.description,
                            documentUrl: doc.url,
                          ),
                        ),
                      );
                    },
                    onShare: () {
                      Share.share(
                        'Check out this document: ${doc.url}',
                        subject: doc.title,
                      );
                    },
                    onCopy: () {
                      Clipboard.setData(ClipboardData(text: doc.url));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Document link copied to clipboard'),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }

  // Empty state widget for document list
  Widget _buildEmptyState(String type) {
    // Select icon and messages based on document type
    IconData icon;
    String message;
    String suggestion;

    switch (type) {
      case 'Template':
        icon = Icons.article_outlined;
        message = 'No templates available';
        suggestion = 'New templates will appear here';
        break;
      case 'Region Office Order':
        icon = Icons.gavel_outlined;
        message = 'No region office orders';
        suggestion = 'Check back later for updates';
        break;
      case 'Central Office Order':
        icon = Icons.policy_outlined;
        message = 'No central office orders';
        suggestion = 'New orders will appear here';
        break;
      case 'Recent':
        icon = Icons.history_outlined;
        message = 'No recent documents';
        suggestion = 'Recently viewed documents will appear here';
        break;
      default:
        icon = Icons.description_outlined;
        message = 'No documents available';
        suggestion = 'Check back later for updates';
    }

    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        margin: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: Colors.grey[500]),
            const SizedBox(height: 16),
            Text(
              message,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              suggestion,
              style: TextStyle(fontSize: 16, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }
}
