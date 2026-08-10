import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// SearchScreen — search matches by keyword + filter by age / religion / city
// Reuses the same maroon-to-pink gradient design language as the rest of
// the app (#3E0528 -> #9C0864).
// ============================================================================

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();

  // ── Filter state ──────────────────────────────────────────────────────
  RangeValues _ageRange = const RangeValues(21, 45);
  String _selectedReligion = 'Any';
  String _selectedCity = 'Any';

  final List<String> _religionOptions = [
    'Any',
    'Christian',
    'Hindu',
    'Muslim',
    'Sikh',
    'Other',
  ];

  final List<String> _cityOptions = [
    'Any',
    'Kanniyakumari',
    'Chennai',
    'Coimbatore',
    'Madurai',
    'Trichy',
  ];

  // ── Sample searchable profile data (replace with real API data later) ──
  final List<Map<String, String>> _allProfiles = [
    {
      'name': 'KEVIN',
      'image': 'assets/frame_133.png',
      'details': '5\'3" • 39 yr • Christian • Tamil',
      'status': 'Never Married • Kanniyakumari • Tamil Nadu',
      'age': '39',
      'religion': 'Christian',
      'city': 'Kanniyakumari',
    },
    {
      'name': 'KEVIN',
      'image': 'assets/frame_134.png',
      'details': '5\'3" • 39 yr • Christian • Tamil',
      'status': 'Never Married • Kanniyakumari • Tamil Nadu',
      'age': '39',
      'religion': 'Christian',
      'city': 'Kanniyakumari',
    },
  ];

  List<Map<String, String>> get _filteredProfiles {
    final query = _searchController.text.trim().toLowerCase();
    return _allProfiles.where((profile) {
      final matchesQuery =
          query.isEmpty || profile['name']!.toLowerCase().contains(query);
      final age = int.tryParse(profile['age'] ?? '') ?? 0;
      final matchesAge =
          age >= _ageRange.start.round() && age <= _ageRange.end.round();
      final matchesReligion = _selectedReligion == 'Any' ||
          profile['religion'] == _selectedReligion;
      final matchesCity =
          _selectedCity == 'Any' || profile['city'] == _selectedCity;
      return matchesQuery && matchesAge && matchesReligion && matchesCity;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onConnect(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Connection request sent to $name!'),
        backgroundColor: const Color(0xFF3E0528),
      ),
    );
  }

  void _openFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (sheetContext, setSheetState) {
            return Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 24,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0E0E0),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Filter Matches',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF2B2B2B),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Age range
                  Text(
                    'Age: ${_ageRange.start.round()} - ${_ageRange.end.round()} yrs',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF4A1830),
                    ),
                  ),
                  SliderTheme(
                    data: SliderTheme.of(sheetContext).copyWith(
                      activeTrackColor: const Color(0xFF9C0864),
                      inactiveTrackColor: const Color(0xFFF0D6E4),
                      thumbColor: const Color(0xFF3E0528),
                      overlayColor: const Color(0xFF9C0864).withOpacity(0.15),
                    ),
                    child: RangeSlider(
                      values: _ageRange,
                      min: 18,
                      max: 70,
                      divisions: 52,
                      onChanged: (values) {
                        setSheetState(() => _ageRange = values);
                        setState(() => _ageRange = values);
                      },
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Religion dropdown
                  const Text(
                    'Religion',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF4A1830),
                    ),
                  ),
                  const SizedBox(height: 6),
                  _FilterDropdown(
                    value: _selectedReligion,
                    options: _religionOptions,
                    onChanged: (value) {
                      setSheetState(() => _selectedReligion = value);
                      setState(() => _selectedReligion = value);
                    },
                  ),
                  const SizedBox(height: 14),

                  // City dropdown
                  const Text(
                    'City',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF4A1830),
                    ),
                  ),
                  const SizedBox(height: 6),
                  _FilterDropdown(
                    value: _selectedCity,
                    options: _cityOptions,
                    onChanged: (value) {
                      setSheetState(() => _selectedCity = value);
                      setState(() => _selectedCity = value);
                    },
                  ),
                  const SizedBox(height: 22),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF3E0528), Color(0xFF9C0864)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                      ),
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(sheetContext),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Apply Filters',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = _filteredProfiles;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F7F9),
        body: SafeArea(
          child: Column(
            children: [
              // ── Gradient header ─────────────────────────────────────
              Container(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF3E0528), Color(0xFF9C0864)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Text(
                          'Search Matches',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 46,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: TextField(
                              controller: _searchController,
                              onChanged: (_) => setState(() {}),
                              style: const TextStyle(
                                fontSize: 13.5,
                                color: Color(0xFF333333),
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Search by name...',
                                hintStyle: TextStyle(
                                  color: Color(0xFFBBBBBB),
                                  fontSize: 13.5,
                                ),
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: Color(0xFF9C0864),
                                  size: 20,
                                ),
                                border: InputBorder.none,
                                contentPadding:
                                    EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: _openFilterSheet,
                          child: Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.tune,
                              color: Color(0xFF9C0864),
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ── Results ────────────────────────────────────────────
              Expanded(
                child: results.isEmpty
                    ? const _EmptySearchState()
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: results.length,
                        itemBuilder: (context, index) {
                          final profile = results[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _SearchResultCard(
                              name: profile['name']!,
                              imagePath: profile['image']!,
                              details: profile['details']!,
                              status: profile['status']!,
                              onConnect: () => _onConnect(profile['name']!),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Simple filter dropdown ─────────────────────────────────────────────────
class _FilterDropdown extends StatelessWidget {
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  const _FilterDropdown({
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFDDDDDD), width: 1.2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down,
              color: Color(0xFF9C0864)),
          style: const TextStyle(fontSize: 13.5, color: Color(0xFF333333)),
          items: options
              .map((option) =>
                  DropdownMenuItem(value: option, child: Text(option)))
              .toList(),
          onChanged: (newValue) {
            if (newValue != null) onChanged(newValue);
          },
        ),
      ),
    );
  }
}

// ── Search result card ──────────────────────────────────────────────────────
class _SearchResultCard extends StatelessWidget {
  final String name;
  final String imagePath;
  final String details;
  final String status;
  final VoidCallback onConnect;

  const _SearchResultCard({
    required this.name,
    required this.imagePath,
    required this.details,
    required this.status,
    required this.onConnect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imagePath,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 72,
                height: 72,
                color: const Color(0xFFE6E6E6),
                child: const Icon(Icons.person,
                    size: 30, color: Color(0xFFAAAAAA)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF2B2B2B),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  details,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF555555),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  status,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF888888),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onConnect,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: const LinearGradient(
                  colors: [Color(0xFF3E0528), Color(0xFF9C0864)],
                ),
              ),
              child: const Text(
                'Connect',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Empty state when no profiles match filters ─────────────────────────────
class _EmptySearchState extends StatelessWidget {
  const _EmptySearchState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 52, color: Colors.grey.shade300),
          const SizedBox(height: 12),
          const Text(
            'No matches found',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF888888),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Try adjusting your filters',
            style: TextStyle(fontSize: 12, color: Color(0xFFAAAAAA)),
          ),
        ],
      ),
    );
  }
}