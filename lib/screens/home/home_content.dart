import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:eTemplatePad/app/config/images.config.dart';
//import 'package:eTemplatePad/app/config/tag_types.dart'; // Unused - commented out
import 'package:eTemplatePad/screens/document/document_viewer.dart';
import 'package:eTemplatePad/screens/document/document_list.dart';
import 'package:eTemplatePad/screens/home/home.controller.dart';
import 'package:eTemplatePad/shared/models/document.model.dart';
import 'package:eTemplatePad/widgets/cards/document.card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  final TextEditingController _searchController = TextEditingController();
  final HomeController _homeController = Get.put(HomeController());
  bool _isFilterExpanded = false;

  @override
  void initState() {
    super.initState();
    // Add listener to the search controller
    _searchController.addListener(() {
      _homeController.setSearchQuery(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Remove the default AppBar
      appBar: PreferredSize(
        // Here you can set your custom height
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
                      'Welcome to',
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
                            text: 'eD',
                            style: TextStyle(color: ColorsConfig.darkBlue),
                          ),
                          TextSpan(
                            text: 'O',
                            style: TextStyle(color: ColorsConfig.darkYellow),
                          ),
                          TextSpan(
                            text: 'CS',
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
      body: _buildHomeBody(),
    );
  }

  // No need for local data anymore - using controller data

  // Filtered documents based on search and filter - Now using the controller
  // The HomeController handles filtering based on search query and filter

  Widget _buildHomeBody() {
    // Using the controller's reactive data directly

    return RefreshIndicator(
      onRefresh: () async {
        // Trigger data refresh in the controller
        await _homeController.fetchDocuments();
        // Show a snackbar to indicate refresh is complete
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Documents refreshed'),
            duration: Duration(seconds: 1),
          ),
        );
      },
      color: ColorsConfig.primary, // Customize the refresh indicator color
      displacement: 40.0, // Distance from the top
      edgeOffset: 0.0, // Offset from the edge
      backgroundColor: Colors.white,
      strokeWidth: 3.0, // Thickness of the refresh indicator
      triggerMode:
          RefreshIndicatorTriggerMode.onEdge, // Trigger only when at the edge
      child: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search and Filter Section first
            _buildSearchAndFilter(),
            const SizedBox(height: 24),

            // Recent Documents Section with horizontal list
            _buildSectionHeader(
              'Recent Documents',
              onViewAll: () {
                // Navigate to a list of all recent documents
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DocumentListScreen(
                      title: 'Recent Documents',
                      category: 'Recent',
                      documents: _homeController.recentDocuments,
                    ),
                  ),
                );
              },
            ),

            // Horizontal scrolling list for Recent Documents
            Obx(() {
              if (_homeController.recentDocuments.isEmpty) {
                // Special horizontal empty state for recent documents
                return Container(
                  height: 170,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  margin: EdgeInsets.symmetric(vertical: 10),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.history_outlined,
                          size: 36,
                          color: Colors.grey[500],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'No recent documents',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Recently viewed documents will appear here',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return Container(
                height: 170, // Adjusted height for standard document card
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _homeController.recentDocuments.length,
                  itemBuilder: (context, index) {
                    final doc = _homeController.recentDocuments[index];
                    // Determine if it's a template based on tags
                    final isTemplate = doc.tags.contains('Template');

                    // Get icon based on document type
                    String? documentIcon;
                    if (doc.tags.contains('Template')) {
                      documentIcon = ImagesConfig.dict_logo;
                    } else if (doc.tags.contains('Memorandum')) {
                      documentIcon = ImagesConfig.dict_circle_logo;
                    }

                    return Container(
                      width: 280, // Width for standard document card
                      margin: EdgeInsets.only(right: 12),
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
                        enableSwipe:
                            false, // Disable swipe functionality in horizontal scroll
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
                              content: Text(
                                'Document link copied to clipboard',
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              );
            }),

            const SizedBox(height: 24),

            // Show loading indicator when data is being fetched
            Obx(() {
              if (_homeController.isLoading.value) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20.0),
                    child: CircularProgressIndicator(
                      color: ColorsConfig.primary,
                    ),
                  ),
                );
              }
              return SizedBox.shrink();
            }),

            // Show search results section title if searching
            if (_searchController.text.isNotEmpty ||
                _homeController.selectedFilter.isNotEmpty)
              Text(
                'Search Results',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: ColorsConfig.darkBlue,
                ),
              )
            // Show default sections if not searching
            else ...[
              // Templates Section
              _buildSectionHeader(
                'Templates',
                onViewAll: () {
                  // Get all templates
                  final templateDocs = _homeController.allDocuments
                      .where((doc) => doc.tags.contains('Template'))
                      .toList();

                  // Navigate to templates list
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DocumentListScreen(
                        title: 'All Templates',
                        category: 'Template',
                        documents: templateDocs,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),

              // Show template documents
              Obx(() {
                final templateDocs = _homeController.filteredDocuments
                    .where((doc) => doc.tags.contains('Template'))
                    .toList();

                if (templateDocs.isEmpty) {
                  return _buildEmptyState('Template');
                }

                return Column(
                  children: templateDocs
                      .map(
                        (doc) => DocumentCard(
                          title: doc.title,
                          description: doc.description,
                          documentIcon: ImagesConfig.dict_logo, // Template icon
                          isTemplate: true,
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
                              'Check out this template: ${doc.url}',
                              subject: doc.title,
                            );
                          },
                          onCopy: () {
                            Clipboard.setData(ClipboardData(text: doc.url));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Template link copied to clipboard',
                                ),
                              ),
                            );
                          },
                        ),
                      )
                      .toList(),
                );
              }),

              const SizedBox(height: 24),

              // Region Office Order Section
              _buildSectionHeader(
                'Region Office Orders',
                onViewAll: () {
                  // Get all region office orders
                  final regionOrderDocs = _homeController.allDocuments
                      .where((doc) => doc.tags.contains('Region Office Order'))
                      .toList();

                  // Navigate to region orders list
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DocumentListScreen(
                        title: 'All Region Office Orders',
                        category: 'Region Office Order',
                        documents: regionOrderDocs,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),

              // Show Region Office Order documents
              Obx(() {
                final regionOrderDocs = _homeController.filteredDocuments
                    .where((doc) => doc.tags.contains('Region Office Order'))
                    .toList();

                if (regionOrderDocs.isEmpty) {
                  return _buildEmptyState('Region Office Order');
                }

                return Column(
                  children: regionOrderDocs
                      .map(
                        (doc) => DocumentCard(
                          title: doc.title,
                          description: doc.description,
                          documentIcon: ImagesConfig.dict_circle_logo,
                          isTemplate: false,
                          tag: 'Region Office Order',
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
                              'Check out this order: ${doc.url}',
                              subject: doc.title,
                            );
                          },
                          onCopy: () {
                            Clipboard.setData(ClipboardData(text: doc.url));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Document link copied to clipboard',
                                ),
                              ),
                            );
                          },
                        ),
                      )
                      .toList(),
                );
              }),

              const SizedBox(height: 24),

              // Central Office Order Section
              _buildSectionHeader(
                'Central Office Orders',
                onViewAll: () {
                  // Get all central office orders
                  final centralOrderDocs = _homeController.allDocuments
                      .where((doc) => doc.tags.contains('Central Office Order'))
                      .toList();

                  // Navigate to central orders list
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DocumentListScreen(
                        title: 'All Central Office Orders',
                        category: 'Central Office Order',
                        documents: centralOrderDocs,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),

              // Show Central Office Order documents
              Obx(() {
                final centralOrderDocs = _homeController.filteredDocuments
                    .where((doc) => doc.tags.contains('Central Office Order'))
                    .toList();

                if (centralOrderDocs.isEmpty) {
                  return _buildEmptyState('Central Office Order');
                }

                return Column(
                  children: centralOrderDocs
                      .map(
                        (doc) => DocumentCard(
                          title: doc.title,
                          description: doc.description,
                          documentIcon: ImagesConfig.dict_circle_logo,
                          isTemplate: false,
                          tag: 'Central Office Order',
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
                              'Check out this order: ${doc.url}',
                              subject: doc.title,
                            );
                          },
                          onCopy: () {
                            Clipboard.setData(ClipboardData(text: doc.url));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Document link copied to clipboard',
                                ),
                              ),
                            );
                          },
                        ),
                      )
                      .toList(),
                );
              }),
            ],

            const SizedBox(height: 8),

            // Show filtered results when searching
            if (_searchController.text.isNotEmpty ||
                _homeController.selectedFilter.isNotEmpty)
              Obx(() {
                if (_homeController.filteredDocuments.isNotEmpty) {
                  return Column(
                    children: _homeController.filteredDocuments.map((doc) {
                      // Determine if it's a template based on tags
                      final isTemplate = doc.tags.contains('Template');

                      // Get icon based on document type
                      String? documentIcon;
                      if (doc.tags.contains('Template')) {
                        documentIcon = ImagesConfig.dict_logo;
                      } else if (doc.tags.contains('Memorandum')) {
                        documentIcon = ImagesConfig.dict_circle_logo;
                      }

                      return DocumentCard(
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
                              content: Text(
                                'Document link copied to clipboard',
                              ),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  );
                } else {
                  return _buildNoResultsMessage();
                }
              }),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, {required VoidCallback onViewAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: ColorsConfig.darkBlue,
          ),
        ),
        TextButton(
          onPressed: onViewAll,
          child: Text(
            'View All',
            style: TextStyle(
              color: ColorsConfig.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchAndFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search bar with clear button
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withOpacity(0.3)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                spreadRadius: 1,
              ),
            ],
          ),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search documents...',
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: Icon(Icons.clear, color: Colors.grey),
                      onPressed: () {
                        setState(() {
                          _searchController.clear();
                        });
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 15),
            ),
            onChanged: (value) {
              // Trigger re-build to show/hide clear button
              setState(() {});
            },
          ),
        ),

        // Filter options
        const SizedBox(height: 12),
        Row(
          children: [
            Text(
              'Filter:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: ColorsConfig.darkBlue,
              ),
            ),
            const SizedBox(width: 8),

            // Filter button
            InkWell(
              onTap: () {
                setState(() {
                  _isFilterExpanded = !_isFilterExpanded;
                });
              },
              child: Obx(
                () => Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: _homeController.selectedFilter.isEmpty
                        ? Colors.white
                        : ColorsConfig.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Text(
                        _homeController.selectedFilter.isEmpty
                            ? 'Select filter'
                            : _homeController.selectedFilter.value,
                        style: TextStyle(
                          color: _homeController.selectedFilter.isEmpty
                              ? Colors.grey[600]
                              : ColorsConfig.primary,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        _isFilterExpanded
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down,
                        color: _homeController.selectedFilter.isEmpty
                            ? Colors.grey[600]
                            : ColorsConfig.primary,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Clear filter button if filter is selected
            Obx(() {
              if (_homeController.selectedFilter.isNotEmpty) {
                return IconButton(
                  icon: Icon(Icons.clear, color: Colors.grey[600], size: 18),
                  onPressed: () {
                    _homeController.clearFilter();
                  },
                );
              }
              return SizedBox.shrink();
            }),
          ],
        ),

        // Expanded filter options
        if (_isFilterExpanded)
          Container(
            margin: EdgeInsets.only(top: 8, left: 48),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 5,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Column(
              children: [
                _buildFilterOption('Template'),
                Divider(height: 1, color: Colors.grey.withOpacity(0.3)),
                _buildFilterOption('Region Office Order'),
                Divider(height: 1, color: Colors.grey.withOpacity(0.3)),
                _buildFilterOption('Central Office Order'),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildFilterOption(String optionName) {
    return Obx(() {
      bool isSelected = _homeController.selectedFilter.value == optionName;

      return InkWell(
        onTap: () {
          _homeController.setFilter(optionName);
          setState(() {
            _isFilterExpanded = false;
          });
        },
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          color: isSelected
              ? ColorsConfig.primary.withOpacity(0.1)
              : Colors.transparent,
          child: Text(
            optionName,
            style: TextStyle(
              color: isSelected ? ColorsConfig.primary : Colors.black87,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      );
    });
  }

  Widget _buildNoResultsMessage() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20),
      alignment: Alignment.center,
      child: Column(
        children: [
          Icon(Icons.search_off, size: 40, color: Colors.grey[400]),
          const SizedBox(height: 12),
          Text(
            'No documents found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Try adjusting your search or filter',
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  // Empty state widget for document categories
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
      default:
        icon = Icons.description_outlined;
        message = 'No documents available';
        suggestion = 'Check back later for updates';
    }

    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Column(
          children: [
            Icon(icon, size: 36, color: Colors.grey[500]),
            const SizedBox(height: 8),
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              suggestion,
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }

  // No custom triangle decoration needed now
}
