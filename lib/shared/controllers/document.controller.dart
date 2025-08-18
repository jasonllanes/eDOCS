import 'package:get/get.dart';
import '../models/document.model.dart';
import '../repositories/document.repository.dart';

class DocumentController extends GetxController {
  final DocumentRepository _repository = DocumentRepository();

  // Observable list of documents
  final RxList<Document> documents = <Document>[].obs;

  // Loading state
  final RxBool isLoading = false.obs;

  // Error state
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllDocuments();
  }

  // Fetch all documents
  Future<void> fetchAllDocuments() async {
    isLoading.value = true;
    error.value = '';

    try {
      documents.value = await _repository.getAllDocuments();
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // Get a specific document
  Future<Document?> fetchDocument(int id) async {
    isLoading.value = true;
    error.value = '';

    try {
      final document = await _repository.getDocument(id);
      return document;
    } catch (e) {
      error.value = e.toString();
      return null;
    } finally {
      isLoading.value = false;
    }
  }

  // Add a new document
  Future<bool> addDocument({
    required String title,
    required String url,
    required String description,
    required List<String> tags,
  }) async {
    isLoading.value = true;
    error.value = '';

    try {
      final newDocument = await _repository.addDocument(
        title: title,
        url: url,
        description: description,
        tags: tags,
      );

      documents.add(newDocument);
      return true;
    } catch (e) {
      error.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Update an existing document
  Future<bool> updateDocument({
    required int id,
    String? title,
    String? url,
    String? description,
    List<String>? tags,
  }) async {
    isLoading.value = true;
    error.value = '';

    try {
      final updatedDocument = await _repository.updateDocument(
        id: id,
        title: title,
        url: url,
        description: description,
        tags: tags,
      );

      // Update the document in the list
      final index = documents.indexWhere((doc) => doc.id == id);
      if (index != -1) {
        documents[index] = updatedDocument;
      }

      return true;
    } catch (e) {
      error.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // Delete a document
  Future<bool> deleteDocument(int id) async {
    isLoading.value = true;
    error.value = '';

    try {
      final success = await _repository.deleteDocument(id);

      if (success) {
        // Remove the document from the list
        documents.removeWhere((doc) => doc.id == id);
      }

      return success;
    } catch (e) {
      error.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
