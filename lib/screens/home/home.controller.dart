import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import '../../shared/controllers/auth.controller.dart';
import '../../shared/models/document.model.dart';
import '../../shared/repositories/document.repository.dart';

class HomeController extends GetxController {
  final DocumentRepository _documentRepository = DocumentRepository();
  final AuthController _authController = Get.find<AuthController>();

  // Tab controller for bottom navigation
  late PersistentTabController tabController;

  final RxList<Document> allDocuments = <Document>[].obs;
  final RxList<Document> recentDocuments = <Document>[].obs;
  final RxList<Document> filteredDocuments = <Document>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxString selectedFilter = ''.obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Note: The tabController is now initialized by the Home widget
    // and assigned directly to this controller, so we don't initialize it here.

    // Ensure documents are loaded immediately
    fetchDocuments(); // If we're still empty after a moment (could happen due to async timing),
    // try loading again
    Future.delayed(Duration(milliseconds: 500), () {
      if (allDocuments.isEmpty) {
        fetchDocuments();
      }
    });
  }

  // Method to navigate to a specific tab
  void switchToTab(int index) {
    if (tabController.index != index) {
      tabController.jumpToTab(index);
    }
  }

  // Fetch all documents
  Future<void> fetchDocuments() async {
    isLoading.value = true;
    error.value = '';

    try {
      // Check if user is logged in
      if (!_authController.isLoggedIn.value) {
        throw Exception('User not logged in');
      }

      // Get documents from repository
      final documents = await _documentRepository.getAllDocuments();

      if (documents.isEmpty) {
        // Handle empty response
        print("Warning: Received empty documents list from repository");
      }

      allDocuments.value = documents;

      // Set recent documents (most recent 4)
      recentDocuments.value = documents.isNotEmpty
          ? documents.take(4).toList()
          : [];

      // Apply current filter and search
      applyFilterAndSearch();

      // If there was no data, set a descriptive error
      if (documents.isEmpty) {
        error.value = 'No documents available. Please try again later.';
      }
    } catch (e) {
      print("Error fetching documents: ${e.toString()}");
      error.value = e.toString();

      // Show the error to the user via Get.snackbar if available
      try {
        Get.snackbar(
          'Error Loading Documents',
          'Please try again or check your connection.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
          duration: Duration(seconds: 3),
        );
      } catch (_) {
        // Fallback if Get.snackbar is not available
        print("Could not show snackbar for error: $error");
      }
    } finally {
      isLoading.value = false;
    }
  }

  // Apply search and filter to documents
  void applyFilterAndSearch() {
    if (allDocuments.isEmpty) {
      filteredDocuments.value = [];
      return;
    }

    filteredDocuments.value = allDocuments.where((document) {
      // Apply text search
      final searchMatch =
          searchQuery.isEmpty ||
          document.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          document.description.toLowerCase().contains(
            searchQuery.toLowerCase(),
          );

      // Apply tag filter
      final filterMatch =
          selectedFilter.isEmpty ||
          document.tags.contains(selectedFilter.value);

      return searchMatch && filterMatch;
    }).toList();
  }

  // Set search query
  void setSearchQuery(String query) {
    searchQuery.value = query;
    applyFilterAndSearch();
  }

  // Set filter
  void setFilter(String filter) {
    selectedFilter.value = filter;
    applyFilterAndSearch();
  }

  // Clear filter
  void clearFilter() {
    selectedFilter.value = '';
    applyFilterAndSearch();
  }

  // Get documents by tag
  List<Document> getDocumentsByTag(String tag) {
    if (allDocuments.isEmpty) return [];

    return allDocuments.where((doc) => doc.tags.contains(tag)).toList();
  }

  @override
  void onClose() {
    // We don't need to dispose the tabController here anymore
    // since it's managed by the Home widget
    super.onClose();
  }
}
