import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mitti_khata/core/theme/color_tokens.dart';
import 'package:mitti_khata/core/routing/route_names.dart';

class GlobalSearchSheet extends StatefulWidget {
  const GlobalSearchSheet({super.key});

  @override
  State<GlobalSearchSheet> createState() => _GlobalSearchSheetState();
}

class _GlobalSearchSheetState extends State<GlobalSearchSheet> {
  final TextEditingController _queryController = TextEditingController();
  List<SearchItem> _results = [];

  // Mock Global Search Index
  final List<SearchItem> _searchIndex = [
    SearchItem(title: 'Survey Plot 322/1 (Soybean field)', type: 'Land', route: '${MKRoutes.lands}/1'),
    SearchItem(title: 'Survey Plot 410/2 (Wheat pasture)', type: 'Land', route: '${MKRoutes.lands}/2'),
    SearchItem(title: 'Sovereign Carbon Reward Scheme', type: 'Scheme', route: MKRoutes.govSchemes),
    SearchItem(title: 'Soil Health Compost Subsidy', type: 'Scheme', route: MKRoutes.govSchemes),
    SearchItem(title: 'Satellite Soil Audit June 2026', type: 'Timeline Log', route: MKRoutes.timeline),
    SearchItem(title: 'Organic Certification PDF', type: 'Document Vault', route: MKRoutes.documentVault),
    SearchItem(title: 'Land Registry Deed Khasra 322', type: 'Document Vault', route: MKRoutes.documentVault),
  ];

  void _onSearch(String query) {
    if (query.isEmpty) {
      setState(() => _results = []);
      return;
    }
    final q = query.toLowerCase();
    setState(() {
      _results = _searchIndex
          .where((item) =>
              item.title.toLowerCase().contains(q) ||
              item.type.toLowerCase().contains(q))
          .toList();
    });
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: MKColors.outline.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 16),
          // Search Input Bar
          TextField(
            controller: _queryController,
            autofocus: true,
            onChanged: _onSearch,
            style: const TextStyle(fontFamily: 'Inter', fontSize: 15),
            decoration: InputDecoration(
              hintText: 'Search lands, schemes, logs, documents...',
              prefixIcon: const Icon(Icons.search_rounded, color: MKColors.primary),
              suffixIcon: _queryController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _queryController.clear();
                        _onSearch('');
                      },
                    )
                  : null,
              filled: true,
              fillColor: MKColors.backgroundAlt,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
          const SizedBox(height: 20),
          // List View Results
          Expanded(
            child: _queryController.text.isEmpty
                ? _buildRecentSearches()
                : _results.isEmpty
                    ? const Center(
                        child: Text(
                          'No records found (कोई परिणाम नहीं मिला)',
                          style: TextStyle(fontFamily: 'Inter', color: MKColors.outline),
                        ),
                      )
                    : ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: _results.length,
                        itemBuilder: (context, index) {
                          final item = _results[index];
                          return ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: _getTypeColor(item.type).withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(_getTypeIcon(item.type), color: _getTypeColor(item.type), size: 20),
                            ),
                            title: Text(
                              item.title,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: MKColors.onSurface,
                              ),
                            ),
                            subtitle: Text(
                              item.type,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 11,
                                color: MKColors.outline,
                              ),
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: MKColors.outline),
                            onTap: () {
                              Navigator.pop(context);
                              context.go(item.route);
                            },
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentSearches() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Search Suggestions',
          style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 14, fontWeight: FontWeight.bold, color: MKColors.outline),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _SuggestionChip(
              label: 'Plot 322',
              onTap: () {
                _queryController.text = '322';
                _onSearch('322');
              },
            ),
            _SuggestionChip(
              label: 'Carbon Reward',
              onTap: () {
                _queryController.text = 'Carbon';
                _onSearch('Carbon');
              },
            ),
            _SuggestionChip(
              label: 'June Audit',
              onTap: () {
                _queryController.text = 'June';
                _onSearch('June');
              },
            ),
            _SuggestionChip(
              label: 'Deed PDF',
              onTap: () {
                _queryController.text = 'Deed';
                _onSearch('Deed');
              },
            ),
          ],
        ),
      ],
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'Land': return MKColors.primary;
      case 'Scheme': return MKColors.secondary;
      case 'Timeline Log': return MKColors.tertiary;
      default: return Colors.blue;
    }
  }

  IconData _getTypeIcon(String type) {
    switch (type) {
      case 'Land': return Icons.landscape_rounded;
      case 'Scheme': return Icons.account_balance_rounded;
      case 'Timeline Log': return Icons.history_rounded;
      default: return Icons.cloud_done_rounded;
    }
  }
}

class _SuggestionChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _SuggestionChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onTap,
      backgroundColor: MKColors.backgroundAlt,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      labelStyle: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: MKColors.onSurface, fontWeight: FontWeight.w600),
    );
  }
}

class SearchItem {
  final String title;
  final String type;
  final String route;

  SearchItem({required this.title, required this.type, required this.route});
}
