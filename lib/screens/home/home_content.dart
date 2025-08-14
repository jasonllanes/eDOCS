import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:eTemplatePad/app/config/images.config.dart';
import 'package:eTemplatePad/screens/document/document_viewer.dart';
import 'package:eTemplatePad/widgets/cards/document.card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = '';
  bool _isFilterExpanded = false;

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

  // Sample document data for demonstration
  final List<Map<String, dynamic>> _allDocuments = [
    {
      'title': 'Sample Documents 1',
      'description': 'Sample Description limit 30 letters',
      'icon': ImagesConfig.dict_logo,
      'isTemplate': true,
      'category': 'Template',
    },
    {
      'title': 'Project Proposal',
      'description': 'Final draft for the client meeting',
      'icon': ImagesConfig.dict_circle_logo,
      'isTemplate': false,
      'category': 'Memorandum',
    },
    {
      'title': 'Meeting Notes Template',
      'description': 'Standard format for team meetings',
      'isTemplate': true,
      'category': 'Template',
    },
    {
      'title': 'Invoice Template',
      'description': 'Professional invoice with calculations',
      'isTemplate': true,
      'category': 'Template',
    },
    {
      'title': 'Budget Analysis 2025',
      'description': 'Shared by John Smith on Aug 10',
      'isTemplate': false,
      'category': 'Memorandum',
    },
  ];

  // Filtered documents based on search and filter
  List<Map<String, dynamic>> get _filteredDocuments {
    return _allDocuments.where((doc) {
      // Apply text search
      final searchMatch =
          _searchController.text.isEmpty ||
          doc['title'].toLowerCase().contains(
            _searchController.text.toLowerCase(),
          ) ||
          doc['description'].toLowerCase().contains(
            _searchController.text.toLowerCase(),
          );

      // Apply category filter
      final filterMatch =
          _selectedFilter.isEmpty || doc['category'] == _selectedFilter;

      return searchMatch && filterMatch;
    }).toList();
  }

  Widget _buildHomeBody() {
    final filteredDocs = _filteredDocuments;
    final recentDocs = _allDocuments
        .take(4)
        .toList(); // Always show recent docs (unfiltered)
    final searchResults = filteredDocs;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search and Filter Section first
            _buildSearchAndFilter(),
            const SizedBox(height: 24),

            // Recent Documents Section with horizontal list
            _buildSectionHeader('Recent Documents', onViewAll: () {}),

            // Horizontal scrolling list for Recent Documents
            Container(
              height: 170, // Adjusted height for standard document card
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: recentDocs.length,
                itemBuilder: (context, index) {
                  final doc = recentDocs[index];
                  return Container(
                    width: 280, // Width for standard document card
                    margin: EdgeInsets.only(right: 12),
                    child: DocumentCard(
                      title: doc['title'],
                      description: doc['description'],
                      documentIcon: doc['icon'],
                      isTemplate: doc['isTemplate'] ?? false,
                      enableSwipe:
                          false, // Disable swipe functionality in horizontal scroll
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DocumentViewer(
                              title: doc['title'],
                              description: doc['description'],
                              documentUrl:
                                  'https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                            ),
                          ),
                        );
                      },
                      onShare: () {
                        Share.share(
                          'Check out this document: https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                          subject: doc['title'],
                        );
                      },
                      onCopy: () {
                        Clipboard.setData(
                          ClipboardData(
                            text:
                                'https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                          ),
                        );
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
            ),

            const SizedBox(height: 24),

            // Show search results section title if searching
            if (_searchController.text.isNotEmpty || _selectedFilter.isNotEmpty)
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
              _buildSectionHeader('Templates', onViewAll: () {}),
              const SizedBox(height: 8),

              // Show template documents
              ...filteredDocs
                  .where((doc) => doc['isTemplate'] == true)
                  .map(
                    (doc) => DocumentCard(
                      title: doc['title'],
                      description: doc['description'],
                      documentIcon: doc['icon'],
                      isTemplate: true,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DocumentViewer(
                              title: doc['title'],
                              description: doc['description'],
                              documentUrl:
                                  'https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                            ),
                          ),
                        );
                      },
                      onShare: () {
                        Share.share(
                          'Check out this template: https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                          subject: doc['title'],
                        );
                      },
                      onCopy: () {
                        Clipboard.setData(
                          ClipboardData(
                            text:
                                'https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Template link copied to clipboard'),
                          ),
                        );
                      },
                    ),
                  ),

              const SizedBox(height: 24),

              // Memorandums Section
              _buildSectionHeader('Memorandums', onViewAll: () {}),
              const SizedBox(height: 8),

              // Show memorandum documents
              ...filteredDocs
                  .where((doc) => doc['category'] == 'Memorandum')
                  .map(
                    (doc) => DocumentCard(
                      title: doc['title'],
                      description: doc['description'],
                      documentIcon: doc['icon'],
                      isTemplate: false,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DocumentViewer(
                              title: doc['title'],
                              description: doc['description'],
                              documentUrl:
                                  'https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                            ),
                          ),
                        );
                      },
                      onShare: () {
                        Share.share(
                          'Check out this memorandum: https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                          subject: doc['title'],
                        );
                      },
                      onCopy: () {
                        Clipboard.setData(
                          ClipboardData(
                            text:
                                'https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                          ),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Memorandum link copied to clipboard',
                            ),
                          ),
                        );
                      },
                    ),
                  ),
            ],

            const SizedBox(height: 8),

            // Show filtered results when searching
            if (_searchController.text.isNotEmpty ||
                _selectedFilter.isNotEmpty) ...[
              if (searchResults.isNotEmpty)
                ...searchResults.map(
                  (doc) => DocumentCard(
                    title: doc['title'],
                    description: doc['description'],
                    documentIcon: doc['icon'],
                    isTemplate: doc['isTemplate'] ?? false,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DocumentViewer(
                            title: doc['title'],
                            description: doc['description'],
                            documentUrl:
                                'https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                          ),
                        ),
                      );
                    },
                    onShare: () {
                      Share.share(
                        'Check out this document: https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                        subject: doc['title'],
                      );
                    },
                    onCopy: () {
                      Clipboard.setData(
                        ClipboardData(
                          text:
                              'https://docs.google.com/spreadsheets/d/1_RVEkRBH5YavOcPo_NDcPpO-Mzmc3IaH/edit?gid=244896738#gid=244896738',
                        ),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Document link copied to clipboard'),
                        ),
                      );
                    },
                  ),
                )
              else
                _buildNoResultsMessage(),
            ],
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
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: _selectedFilter.isEmpty
                      ? Colors.white
                      : ColorsConfig.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Text(
                      _selectedFilter.isEmpty
                          ? 'Select filter'
                          : _selectedFilter,
                      style: TextStyle(
                        color: _selectedFilter.isEmpty
                            ? Colors.grey[600]
                            : ColorsConfig.primary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      _isFilterExpanded
                          ? Icons.arrow_drop_up
                          : Icons.arrow_drop_down,
                      color: _selectedFilter.isEmpty
                          ? Colors.grey[600]
                          : ColorsConfig.primary,
                    ),
                  ],
                ),
              ),
            ),

            // Clear filter button if filter is selected
            if (_selectedFilter.isNotEmpty)
              IconButton(
                icon: Icon(Icons.clear, color: Colors.grey[600], size: 18),
                onPressed: () {
                  setState(() {
                    _selectedFilter = '';
                  });
                },
              ),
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
                _buildFilterOption('Memorandum'),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildFilterOption(String optionName) {
    bool isSelected = _selectedFilter == optionName;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedFilter = optionName;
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

  // No custom triangle decoration needed now
}
