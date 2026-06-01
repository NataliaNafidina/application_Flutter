import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/async_error_view.dart';
import '../../../../core/widgets/empty_state.dart';
import '../providers/places_providers.dart';
import '../providers/search_history_providers.dart';
import '../widgets/place_compact_tile.dart';
import '../widgets/places_search_bar.dart';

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

  void _applyHistoryQuery(String query) {
    _controller.text = query;
    ref.read(searchQueryProvider.notifier).state = query;
    ref.read(searchHistoryActionsProvider).applyQuery(query);
  }

  @override
  Widget build(BuildContext context) {
    final resultsAsync = ref.watch(searchResultsProvider);
    final query = ref.watch(searchQueryProvider);
    final historyAsync = ref.watch(searchHistoryProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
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
            if (query.trim().isEmpty)
              historyAsync.when(
                loading: () => const SizedBox.shrink(),
                error: (_, _) => const SizedBox.shrink(),
                data: (history) {
                  if (history.isEmpty) return const SizedBox.shrink();
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Недавние запросы',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: history
                                .map(
                                  (item) => ActionChip(
                                    label: Text(item),
                                    onPressed: () => _applyHistoryQuery(item),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            Expanded(
              child: resultsAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => AsyncErrorView(
                  message: e.toString().replaceFirst('Exception: ', ''),
                  onRetry: () =>
                      ref.invalidate(placesCatalogSyncProvider),
                ),
                data: (places) {
                  if (query.trim().isNotEmpty && places.isEmpty) {
                    return const EmptyState(
                      icon: Icons.search_off,
                      title: 'Ничего не найдено',
                      subtitle: 'Попробуйте другой запрос.',
                    );
                  }
                  if (query.trim().isEmpty) {
                    return const Center(
                      child: Text('Введите запрос для поиска'),
                    );
                  }
                  return ListView.builder(
                    itemCount: places.length,
                    itemBuilder: (context, index) {
                      final place = places[index];
                      return PlaceCompactTile(
                        place: place,
                        onTap: () => context.push('/places/${place.id}'),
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
