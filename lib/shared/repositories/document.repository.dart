import '../api/document.api.dart';
import '../models/document.model.dart';

class DocumentRepository {
  final DocumentApiService _apiService = DocumentApiService();

  // Get all documents
  Future<List<Document>> getAllDocuments() async {
    return await _apiService.getAllDocuments();
  }

  // Get a single document by ID
  Future<Document> getDocument(int id) async {
    return await _apiService.getDocument(id);
  }

  // Add a new document
  Future<Document> addDocument({
    required String title,
    required String url,
    required String description,
    required List<String> tags,
  }) async {
    final document = Document(
      title: title,
      url: url,
      description: description,
      tags: tags,
    );

    return await _apiService.addDocument(document);
  }

  // Update an existing document
  Future<Document> updateDocument({
    required int id,
    String? title,
    String? url,
    String? description,
    List<String>? tags,
  }) async {
    // First, fetch the current document data
    final currentDocument = await _apiService.getDocument(id);

    // Update only the fields that were provided
    final updatedDocument = currentDocument.copyWith(
      title: title,
      url: url,
      description: description,
      tags: tags,
    );

    return await _apiService.updateDocument(updatedDocument);
  }

  // Delete a document
  Future<bool> deleteDocument(int id) async {
    return await _apiService.deleteDocument(id);
  }
}
