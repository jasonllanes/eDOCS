import 'package:get/get.dart';
import '../../app/config/tag_types.dart';
import '../../shared/controllers/auth.controller.dart';
import '../../shared/models/document.model.dart';
import '../../shared/repositories/document.repository.dart';

class UploadController extends GetxController {
  final DocumentRepository _documentRepository = DocumentRepository();
  final AuthController _authController = Get.find<AuthController>();

  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxString selectedTag = 'Template'.obs;
  final RxList<String> selectedTags = <String>[].obs;

  // Available tags
  final List<String> availableTags = DocumentTagType.allTags;

  // Set selected tag
  void setSelectedTag(String tag) {
    selectedTag.value = tag;
    if (!selectedTags.contains(tag)) {
      selectedTags.add(tag);
    }
  }

  // Remove a tag
  void removeTag(String tag) {
    selectedTags.remove(tag);
  }

  // Add a document
  Future<bool> uploadDocument({
    required String title,
    required String url,
    required String description,
  }) async {
    isLoading.value = true;
    error.value = '';

    try {
      // Check if user is logged in
      if (!_authController.isLoggedIn.value) {
        throw Exception('User not logged in');
      }

      // Create document
      final document = Document(
        title: title,
        url: url,
        description: description,
        tags: selectedTags,
      );

      // Upload document
      await _documentRepository.addDocument(
        title: title,
        url: url,
        description: description,
        tags: selectedTags,
      );

      return true;
    } catch (e) {
      error.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
