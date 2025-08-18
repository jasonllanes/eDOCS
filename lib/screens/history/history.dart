import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:eTemplatePad/app/config/images.config.dart';
import 'package:eTemplatePad/screens/document/document_viewer.dart';
import 'package:eTemplatePad/screens/history/history.controller.dart';
import 'package:eTemplatePad/screens/home/home.controller.dart';
import 'package:eTemplatePad/shared/models/document.model.dart';

// Activity types for history entries
enum ActivityType { viewed, created, edited }

// Model for history entry
class HistoryEntry {
  final Document document;
  final DateTime timestamp;
  final ActivityType activityType;

  HistoryEntry({
    required this.document,
    required this.timestamp,
    required this.activityType,
  });
}

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  // Use the History controller to manage history entries
  final HistoryController _historyController = Get.put(HistoryController());

  @override
  void initState() {
    super.initState();
    // You could load saved history data here
  }

  // Refresh history - simulates fetching new history data
  Future<void> _refreshHistory() async {
    // Simulate network delay
    await Future.delayed(Duration(seconds: 1));

    // Show a snackbar for feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('History refreshed'),
        duration: Duration(seconds: 1),
      ),
    );

    // In a real app, you would refresh data from a repository or API here

    return Future.value();
  }

  // Record a document as viewed
  void _recordDocumentViewed(Document document) {
    // Add to history with viewed activity
    _historyController.historyEntries.add(
      HistoryEntry(
        document: document,
        timestamp: DateTime.now(),
        activityType: ActivityType.viewed,
      ),
    );

    // Sort entries by timestamp
    _historyController.historyEntries.sort(
      (a, b) => b.timestamp.compareTo(a.timestamp),
    );

    // Show a brief confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Document viewed: ${document.title}'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  // You can add methods here for real history management
  // For example: methods to load history from storage, filter by date, etc.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Use HomeController to switch to home tab (index 0)
          if (Get.isRegistered<HomeController>()) {
            Get.find<HomeController>().switchToTab(0);
          }
        },
        backgroundColor: ColorsConfig.primary,
        child: Icon(Icons.home, color: Colors.white),
        tooltip: 'Go to Home',
      ),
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
                      'Recent',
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
                            text: 'History',
                            style: TextStyle(color: ColorsConfig.darkBlue),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // Clear history button
                IconButton(
                  icon: Icon(Icons.delete_outline, color: Colors.grey[600]),
                  onPressed: () {
                    // Show confirmation dialog
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Clear History'),
                        content: Text(
                          'Are you sure you want to clear your document history?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: Text('CANCEL'),
                          ),
                          TextButton(
                            onPressed: () {
                              // Actually clear the history using the controller
                              _historyController.clearHistory();

                              Navigator.of(context).pop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('History cleared')),
                              );
                            },
                            child: Text('CLEAR'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      body: Obx(() {
        if (_historyController.historyEntries.isEmpty) {
          // Add RefreshIndicator around the empty state too
          return RefreshIndicator(
            onRefresh: _refreshHistory,
            color: ColorsConfig.primary,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.7,
                  child: _buildEmptyState(),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _refreshHistory,
          color: ColorsConfig.primary,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(16),
            itemCount: _historyController.historyEntries.length,
            itemBuilder: (context, index) {
              final entry = _historyController.historyEntries[index];
              return _buildHistoryItem(entry);
            },
          ),
        );
      }),
    );
  }

  Widget _buildHistoryItem(HistoryEntry entry) {
    // Format timestamp
    final formatter = DateFormat('MMM dd, yyyy - hh:mm a');
    final dateString = formatter.format(entry.timestamp);

    // Get icon based on document type
    String? documentIcon;
    if (entry.document.tags.contains('Template')) {
      documentIcon = ImagesConfig.dict_logo;
    } else {
      documentIcon = ImagesConfig.dict_circle_logo;
    }

    // Get activity icon and text
    IconData activityIcon;
    String activityText;
    Color activityColor;

    switch (entry.activityType) {
      case ActivityType.viewed:
        activityIcon = Icons.visibility;
        activityText = 'Viewed';
        activityColor = Colors.blue;
        break;
      case ActivityType.created:
        activityIcon = Icons.add_circle;
        activityText = 'Created';
        activityColor = Colors.green;
        break;
      case ActivityType.edited:
        activityIcon = Icons.edit;
        activityText = 'Edited';
        activityColor = Colors.orange;
        break;
    }

    return Card(
      elevation: 2,
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          // Record document as viewed before navigating
          _recordDocumentViewed(entry.document);

          // Navigate to document details
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DocumentViewer(
                title: entry.document.title,
                description: entry.document.description,
                documentUrl: entry.document.url,
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row with document icon and activity
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Document icon and type
                  Row(
                    children: [
                      Image.asset(documentIcon, width: 24, height: 24),
                      SizedBox(width: 8),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: entry.document.tags.contains('Template')
                              ? ColorsConfig.darkBlue
                              : ColorsConfig.red,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          entry.document.tags.isNotEmpty
                              ? entry.document.tags.first
                              : 'Document',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Activity badge
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: activityColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: activityColor.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(activityIcon, size: 14, color: activityColor),
                        SizedBox(width: 4),
                        Text(
                          activityText,
                          style: TextStyle(
                            fontSize: 12,
                            color: activityColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12),

              // Document title
              Text(
                entry.document.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: ColorsConfig.darkBlue,
                ),
              ),

              SizedBox(height: 8),

              // Document description (truncated)
              Text(
                entry.document.description.length > 120
                    ? '${entry.document.description.substring(0, 120)}...'
                    : entry.document.description,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              SizedBox(height: 16),

              // Bottom row with date and view button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Date
                  Text(
                    dateString,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                  // View button
                  Row(
                    children: [
                      Text(
                        'View Document',
                        style: TextStyle(
                          fontSize: 14,
                          color: ColorsConfig.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward,
                        size: 16,
                        color: ColorsConfig.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Container(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history_outlined, size: 72, color: Colors.grey[300]),
            SizedBox(height: 24),
            Text(
              'No History',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Your document activity history will appear here',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // Use HomeController to switch to home tab (index 0)
                if (Get.isRegistered<HomeController>()) {
                  Get.find<HomeController>().switchToTab(0);
                }
              },
              icon: Icon(Icons.home),
              label: Text('Go to Home'),
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsConfig.primary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Pull down to refresh',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
