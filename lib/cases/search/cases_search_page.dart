import 'package:flutter/material.dart';

class CustomSearchAnchor extends StatefulWidget {
  const CustomSearchAnchor({super.key});

  @override
  _CustomSearchAnchorState createState() => _CustomSearchAnchorState();
}

class _CustomSearchAnchorState extends State<CustomSearchAnchor> {
  String _currentQuery = '';
  List<String> _searchResults = [];

  // Simulate a search function
  void _performSearch(String query) {
    // In a real app, you'd fetch data from an API or filter a local list.
    // For this example, we'll just filter a static list.
    final allItems = ['Apple', 'Banana', 'Cherry', 'Date', 'Elderberry'];
    setState(() {
      _currentQuery = query;
      _searchResults = allItems
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SearchAnchor(
              builder: (BuildContext context, SearchController controller) {
                return SearchBar(
                  controller: controller,
                  hintText: 'Search fruits...',
                  onChanged: (query) {
                    // This is where we trigger the search on every keystroke
                    _performSearch(query);
                    controller.openView(); // This will show the suggestions
                  },
                  onSubmitted: _performSearch,
                  leading: const Icon(Icons.search),
                );
              },
              suggestionsBuilder:
                  (BuildContext context, SearchController controller) {
                // Return a list of widgets for suggestions based on the current query
                // For this example, we'll use the same search results.
                return _searchResults.map((result) {
                  return ListTile(
                    title: Text(result),
                    onTap: () {
                      // Handle suggestion tap, e.g., navigate to a details page
                      controller.closeView(result);
                    },
                  );
                }).toList();
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _searchResults.isNotEmpty
                  ? ListView.builder(
                      itemCount: _searchResults.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            title: Text(_searchResults[index]),
                          ),
                        );
                      },
                    )
                  : const Center(
                      child: Text('Start typing to see results.'),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
