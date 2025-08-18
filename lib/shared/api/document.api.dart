import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../app/config/environment.dart';
import '../models/document.model.dart';
import '../services/auth_interceptor.dart';

class DocumentApiService {
  String get _baseUrl {
    final url = Environment.apiUrl;
    if (url.isEmpty) {
      throw Exception('API URL not configured. Please check your .env file.');
    }
    return url;
  }

  // Get all documents
  Future<List<Document>> getAllDocuments() async {
    final url = Uri.parse('${_baseUrl}docs/all/');

    try {
      final client = await AuthInterceptor.getClient();
      final response = await client.get(url);
      client.close();

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Document.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load documents: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching documents: $e');
    }
  } // Get a specific document by ID

  Future<Document> getDocument(int id) async {
    final url = Uri.parse('${_baseUrl}docs/$id/');

    try {
      final client = await AuthInterceptor.getClient();
      final response = await client.get(url);
      client.close();

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Document.fromJson(data);
      } else {
        throw Exception('Failed to load document: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching document: $e');
    }
  }

  // Add a new document
  Future<Document> addDocument(Document document) async {
    final url = Uri.parse('${_baseUrl}docs/all/');

    try {
      final client = await AuthInterceptor.getClient();
      final response = await client.post(
        url,
        body: json.encode(document.toJson()),
      );
      client.close();

      if (response.statusCode == 201) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Document.fromJson(data);
      } else {
        throw Exception('Failed to create document: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error creating document: $e');
    }
  }

  // Update an existing document
  Future<Document> updateDocument(Document document) async {
    if (document.id == null) {
      throw Exception('Document ID cannot be null for update operation');
    }

    final url = Uri.parse('${_baseUrl}docs/${document.id}/');

    try {
      final client = await AuthInterceptor.getClient();
      final response = await client.put(
        url,
        body: json.encode(document.toJson()),
      );
      client.close();

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Document.fromJson(data);
      } else {
        throw Exception('Failed to update document: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error updating document: $e');
    }
  }

  // Delete a document
  Future<bool> deleteDocument(int id) async {
    final url = Uri.parse('${_baseUrl}docs/$id/');

    try {
      final client = await AuthInterceptor.getClient();
      final response = await client.delete(url);
      client.close();

      if (response.statusCode == 204) {
        return true;
      } else {
        throw Exception('Failed to delete document: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error deleting document: $e');
    }
  }
}
