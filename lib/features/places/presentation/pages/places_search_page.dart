import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/empty_state.dart';
import '../providers/places_providers.dart';
import '../widgets/place_compact_tile.dart';
import '../widgets/places_search_bar.dart';
import 'place_details_page.dart';

class PlacesSearchPage extends ConsumerStatefulWidget {
  const PlacesSearchPage({super.key});

  @override
  ConsumerState<PlacesSearchPage> createState() => _PlacesSearchPageState();
}

class _PlacesSearchPageState extends ConsumerState<PlacesSearchPage> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: ref.read(searchQueryProvider));
    _controller.addListener(() {
      ref.read(searchQueryProvider.notifier).state = _controller.text;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resultsAsync = ref.watch(searchResultsProvider);
    final query = ref.watch(searchQueryProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.chevron_left, size: 32),
                  ),
                  Expanded(
                    child: Text(
                      'Список интересных мест',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            PlacesSearchBar(
              controller: _controller,
              showClear: query.isNotEmpty,
              onClear: () {
                _controller.clear();
                ref.read(searchQueryProvider.notifier).state = '';
              },
            ),
            Expanded(
              child: resultsAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Ошибка: $e')),
                data: (places) {
                  if (query.trim().isNotEmpty && places.isEmpty) {
                    return const EmptyState(
                      icon: Icons.search_off,
                      title: 'Ничего не найдено',
                      subtitle: 'Попробуйте другой запрос.',
                    );
                  }
                  return ListView.builder(
                    itemCount: places.length,
                    itemBuilder: (context, index) {
                      final place = places[index];
                      return PlaceCompactTile(
                        place: place,
                        onTap: () => Navigator.of(context).push<void>(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                PlaceDetailsPage(placeId: place.id),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
