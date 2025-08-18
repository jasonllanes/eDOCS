import 'package:get/get.dart';
import 'package:eTemplatePad/shared/models/document.model.dart';
import 'package:eTemplatePad/screens/history/history.dart';

class HistoryController extends GetxController {
  // Observable list of history entries
  final RxList<HistoryEntry> historyEntries = <HistoryEntry>[].obs;

  @override
  void onInit() {
    super.onInit();
    // We'll leave this empty - no preset data
  }

  // Add a document view to history
  void addViewedDocument(Document document) {
    historyEntries.add(
      HistoryEntry(
        document: document,
        timestamp: DateTime.now(),
        activityType: ActivityType.viewed,
      ),
    );
    // Keep history sorted (newest first)
    _sortHistory();
  }

  // Add a document creation to history
  void addCreatedDocument(Document document) {
    historyEntries.add(
      HistoryEntry(
        document: document,
        timestamp: DateTime.now(),
        activityType: ActivityType.created,
      ),
    );
    // Keep history sorted (newest first)
    _sortHistory();
  }

  // Add a document edit to history
  void addEditedDocument(Document document) {
    historyEntries.add(
      HistoryEntry(
        document: document,
        timestamp: DateTime.now(),
        activityType: ActivityType.edited,
      ),
    );
    // Keep history sorted (newest first)
    _sortHistory();
  }

  // Clear history
  void clearHistory() {
    historyEntries.clear();
  }

  // Sort history entries by timestamp (newest first)
  void _sortHistory() {
    historyEntries.sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }
}
