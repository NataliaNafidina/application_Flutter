import '../../domain/entities/category.dart';
import '../../domain/entities/place.dart';
import '../../domain/places_filter.dart';
import '../../domain/repositories/places_repository.dart';
import '../catalog/places_catalog.dart';

class PlacesRepositoryMock implements PlacesRepository {
  static const List<Category> categories = PlacesCatalog.categories;

  /// Стабильные URL Wikimedia Commons (проверены) + рабочие Unsplash.
  static const _wiki = 'https://upload.wikimedia.org/wikipedia/commons/thumb';
  static const _unsplash = 'https://images.unsplash.com';

  static final List<Place> _places = [
    Place(
      id: '1',
      name: 'Государственный Эрмитаж',
      categoryId: 'museum',
      shortDescription:
          'Один из крупнейших музеев мира в Зимнем дворце — живопись, скульптура и сокровища империи.',
      fullDescription:
          'Государственный Эрмитаж — главный художественный музей России и один из старейших в мире. '
          'Коллекция насчитывает около трёх миллионов произведений: от древнего Египта до авангарда. '
          'Зимний дворец и Главный штаб образуют единый музейный ансамбль на Дворцовой набережной.',
      address: 'Дворцовая площадь, 2, Санкт-Петербург',
      imageUrls: [
        '$_wiki/d/d9/00_2045_Winter_Palace_-_Hermitage_Museum_St._Petersburg.jpg/960px-00_2045_Winter_Palace_-_Hermitage_Museum_St._Petersburg.jpg',
        '$_wiki/7/75/Winter_Palace_Panorama_2.jpg/960px-Winter_Palace_Panorama_2.jpg',
        '$_wiki/4/48/Winter_Palace_interiors_IMG_7185.JPG/960px-Winter_Palace_interiors_IMG_7185.JPG',
      ],
    ),
    Place(
      id: '2',
      name: 'Невский проспект',
      categoryId: 'special',
      shortDescription:
          'Главная улица города — ансамбль XVIII–XIX веков, магазины, театры и виды на каналы.',
      fullDescription:
          'Невский проспект — центральная магистраль Санкт-Петербурга длиной около 4,5 км. '
          'Здесь соседствуют Казанский собор, Дом книги, Аничков мост и десятки исторических фасадов. '
          'Прогулка по Невскому — лучший способ почувствовать ритм северной столицы.',
      address: 'Невский проспект, Санкт-Петербург',
      imageUrls: [
        '$_unsplash/photo-1513326738677-b964603b136d?w=1200&q=85&auto=format&fit=crop',
        '$_unsplash/photo-1523906834658-6e24ef2386f9?w=1200&q=85&auto=format&fit=crop',
        '$_unsplash/photo-1578662996442-48f60103fc96?w=1200&q=85&auto=format&fit=crop',
      ],
    ),
    Place(
      id: '3',
      name: 'Петропавловская крепость',
      categoryId: 'monument',
      shortDescription:
          'Место основания города на Заячьем острове — собор, бастионы и панорама Невы.',
      fullDescription:
          'Петропавловская крепость заложена Петром I в 1703 году и считается историческим ядром Петербурга. '
          'В Петропавловском соборе покоятся императоры Романовы. С высоты крепостных стен открывается '
          'вид на стрелку Васильевского острова и биржу.',
      address: 'Заячий остров, Санкт-Петербург',
      imageUrls: [
        '$_wiki/1/17/RUS-2016-Aerial-SPB-Peter_and_Paul_Fortress_02.jpg/960px-RUS-2016-Aerial-SPB-Peter_and_Paul_Fortress_02.jpg',
        '$_wiki/9/98/RUS-2016-Aerial-SPB-Peter_and_Paul_Fortress_03_(partial).jpg/960px-RUS-2016-Aerial-SPB-Peter_and_Paul_Fortress_03_(partial).jpg',
        '$_wiki/3/3b/Saint_Petersburg_Peter_and_Paul_Cathedral_01.jpg/960px-Saint_Petersburg_Peter_and_Paul_Cathedral_01.jpg',
      ],
    ),
    Place(
      id: '4',
      name: 'Мариинский театр',
      categoryId: 'theater',
      shortDescription:
          'Легендарная сцена оперы и балета — классические постановки и звёзды мирового уровня.',
      fullDescription:
          'Мариинский театр — один из старейших музыкальных театров России, основан в XVIII веке. '
          'Здесь ставили балеты Чайковского и оперы Мусоргского. Современный концертный зал и историческая '
          'сцена входят в единый театральный комплекс на Театральной площади.',
      address: 'Театральная площадь, 1, Санкт-Петербург',
      imageUrls: [
        '$_wiki/3/31/Mariinsky_Theatre.jpg/960px-Mariinsky_Theatre.jpg',
        '$_wiki/6/60/Mariinsky_Theatre%2C_St._Petersburg.jpg/960px-Mariinsky_Theatre%2C_St._Petersburg.jpg',
        '$_unsplash/photo-1507676184212-d03ab07a013c?w=1200&q=85&auto=format&fit=crop',
      ],
    ),
    Place(
      id: '5',
      name: 'Казанский собор',
      categoryId: 'temple',
      shortDescription:
          'Кафедральный храм на Невском проспекте с колоннадой — памятник победы над Наполеоном.',
      fullDescription:
          'Казанский собор построен по образцу собора Святого Петра в Риме. '
          'На площади перед храмом установлена скульптура М. И. Кутузова и М. Б. Барклая-де-Толли. '
          'Величественный купол и широкая лестница делают собор одним из символов Невского проспекта.',
      address: 'Казанская площадь, 2, Санкт-Петербург',
      imageUrls: [
        '$_wiki/2/24/Kazan_Cathedral_Saint_Petersburg.jpg/960px-Kazan_Cathedral_Saint_Petersburg.jpg',
        '$_wiki/0/08/SP_KazanskyCathedral_2370.jpg/960px-SP_KazanskyCathedral_2370.jpg',
        '$_wiki/9/99/Finishing_of_the_Western_facade_of_the_Kazan_Cathedral.jpg/960px-Finishing_of_the_Western_facade_of_the_Kazan_Cathedral.jpg',
      ],
    ),
    Place(
      id: '6',
      name: 'Храм Спаса на Крови',
      categoryId: 'temple',
      shortDescription:
          'Яркий храм-мозаика на канале Грибоедова — на месте покушения на Александра II.',
      fullDescription:
          'Храм Воскресения Христова, известный как Спас на Крови, отличается пёстрыми куполами '
          'и богатым мозаичным декором внутри. Построен на средства императорской семьи в память '
          'об убитом Александре II. Сегодня это музей мозаики и одна из самых узнаваемых открыток города.',
      address: 'наб. канала Грибоедова, 2Б, Санкт-Петербург',
      imageUrls: [
        '$_wiki/d/d9/Church_of_Our_Savior_on_Spilled_Blood_%28St._Petersburg%2C_2003%29.jpg/960px-Church_of_Our_Savior_on_Spilled_Blood_%28St._Petersburg%2C_2003%29.jpg',
        '$_wiki/d/d9/Church_of_Our_Savior_on_Spilled_Blood_(St._Petersburg,_2003).jpg/960px-Church_of_Our_Savior_on_Spilled_Blood_(St._Petersburg,_2003).jpg',
        '$_unsplash/photo-1556610961-2fecc2620113?w=1200&q=85&auto=format&fit=crop',
      ],
    ),
  ];

  @override
  Future<List<Category>> getCategories() async {
    return List.unmodifiable(categories);
  }

  @override
  Future<void> syncCatalog() async {}

  @override
  Stream<List<Place>> watchPlaces({PlacesFilter? filter}) async* {
    yield _applyFilter(filter);
  }

  @override
  Future<int> cachedPlacesCount() async => _places.length;

  /// Для unit-тестов и демо-fallback.
  Future<List<Place>> getPlaces({PlacesFilter? filter}) async {
    return _applyFilter(filter);
  }

  List<Place> _applyFilter(PlacesFilter? filter) {
    var result = _places;
    if (filter == null || !filter.isActive) {
      return List.unmodifiable(result);
    }
    if (filter.typeFilter != null && filter.typeFilter!.isNotEmpty) {
      result = result
          .where((p) => filter.typeFilter!.contains(p.categoryId))
          .toList();
    }
    final name = filter.nameFilter?.trim().toLowerCase();
    if (name != null && name.isNotEmpty) {
      result = result
          .where(
            (p) =>
                p.name.toLowerCase().contains(name) ||
                p.shortDescription.toLowerCase().contains(name) ||
                p.address.toLowerCase().contains(name),
          )
          .toList();
    }
    return List.unmodifiable(result);
  }

  @override
  Future<Place?> getPlaceById(String id) async {
    for (final place in _places) {
      if (place.id == id) return place;
    }
    return null;
  }

  static Category? categoryById(String id) => PlacesCatalog.categoryById(id);
}
