import '../../domain/entities/category.dart';
import '../../domain/entities/place.dart';
import '../../domain/repositories/places_repository.dart';

class PlacesRepositoryMock implements PlacesRepository {
  static const List<Category> categories = [
    Category(id: 'temple', name: 'Храм', iconKey: 'temple'),
    Category(id: 'monument', name: 'Памятник', iconKey: 'monument'),
    Category(id: 'park', name: 'Парк', iconKey: 'park'),
    Category(id: 'theater', name: 'Театр', iconKey: 'theater'),
    Category(id: 'museum', name: 'Музей', iconKey: 'museum'),
    Category(id: 'hotel', name: 'Отель', iconKey: 'hotel'),
    Category(id: 'restaurant', name: 'Ресторан', iconKey: 'restaurant'),
    Category(id: 'cafe', name: 'Кафе', iconKey: 'cafe'),
    Category(id: 'special', name: 'Особое место', iconKey: 'special'),
  ];

  static final List<Place> _places = [
    Place(
      id: '1',
      name: 'Государственный Эрмитаж',
      categoryId: 'museum',
      shortDescription:
          'Один из крупнейших и самых известных художественных музеев мира, расположенный в Санкт-Петербурге…',
      fullDescription:
          'Один из крупнейших и самых известных художественных музеев мира, расположенный в Санкт-Петербурге. '
          'Его коллекции охватывают историю мирового искусства с древнейших времён до наших дней.',
      address: 'Дворцовая площадь, 2, Санкт-Петербург',
      imageUrl:
          'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=600&q=80',
    ),
    Place(
      id: '2',
      name: 'Исаакиевский собор',
      categoryId: 'temple',
      shortDescription:
          'Величественный православный храм с панорамной колоннадой и богатым внутренним убранством.',
      fullDescription:
          'Исаакиевский собор — один из крупнейших православных храмов Санкт-Петербурга. '
          'С колоннады открывается панорама исторического центра города.',
      address: 'Исаакиевская площадь, 4, Санкт-Петербург',
      imageUrl:
          'https://images.unsplash.com/photo-1555990793-da0b0b0b0b0b?w=600&q=80',
    ),
    Place(
      id: '3',
      name: 'Медный всадник',
      categoryId: 'monument',
      shortDescription:
          'Знаменитый памятник Петру I на Сенатской площади — символ основания города.',
      fullDescription:
          'Памятник «Медный всадник» установлен в честь Петра I. '
          'Это одна из главных достопримечательностей Санкт-Петербурга.',
      address: 'Сенатская площадь, Санкт-Петербург',
      imageUrl:
          'https://images.unsplash.com/photo-1523906834658-6e24ef2386f9?w=600&q=80',
    ),
    Place(
      id: '4',
      name: 'Парк Горького',
      categoryId: 'park',
      shortDescription:
          'Центральный парк культуры и отдыха с набережной, спортивными площадками и зонами отдыха.',
      fullDescription:
          'Парк Горького — популярное место для прогулок, спорта и отдыха на открытом воздухе в Москве.',
      address: 'Крымский Вал, 9, Москва',
      imageUrl:
          'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=600&q=80',
    ),
    Place(
      id: '5',
      name: 'Мариинский театр',
      categoryId: 'theater',
      shortDescription:
          'Легендарный оперный и балетный театр с богатой историей и мировой репутацией.',
      fullDescription:
          'Мариинский театр — один из старейших театров России, известный оперными и балетными постановками.',
      address: 'Театральная площадь, 1, Санкт-Петербург',
      imageUrl:
          'https://images.unsplash.com/photo-1507676184212-d03ed07f77f8?w=600&q=80',
    ),
    Place(
      id: '6',
      name: 'Третьяковская галерея',
      categoryId: 'museum',
      shortDescription:
          'Национальный музей русского изобразительного искусства с богатой коллекцией.',
      fullDescription:
          'Третьяковская галерея хранит уникальную коллекцию русской живописи, икон и графики.',
      address: 'Лаврушинский пер., 10, Москва',
      imageUrl:
          'https://images.unsplash.com/photo-1566127444979-b3d2b654e1c0?w=600&q=80',
    ),
    Place(
      id: '7',
      name: 'Отель «Астория»',
      categoryId: 'hotel',
      shortDescription:
          'Исторический отель в центре Санкт-Петербурга с видом на Исаакиевский собор.',
      fullDescription:
          'Отель «Астория» расположен на главной улице города и сочетает классический интерьер с современным сервисом.',
      address: 'Большая Морская ул., 39, Санкт-Петербург',
      imageUrl:
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=600&q=80',
    ),
    Place(
      id: '8',
      name: 'White Rabbit',
      categoryId: 'restaurant',
      shortDescription:
          'Панорамный ресторан с авторской кухней и видом на исторический центр столицы.',
      fullDescription:
          'White Rabbit — ресторан высокой кухни с панорамным видом на Москву.',
      address: 'Смоленская площадь, 3, Москва',
      imageUrl:
          'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=600&q=80',
    ),
    Place(
      id: '9',
      name: 'Кофемания на Тверской',
      categoryId: 'cafe',
      shortDescription:
          'Популярная кофейня с завтраками, десертами и уютной атмосферой.',
      fullDescription:
          'Кофемания — сеть кофеен с широким меню и комфортным залом для встреч.',
      address: 'ул. Тверская, 22, Москва',
      imageUrl:
          'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=600&q=80',
    ),
    Place(
      id: '10',
      name: 'Красная площадь',
      categoryId: 'special',
      shortDescription:
          'Главная площадь Москвы и символ российской истории с собором Василия Блаженного.',
      fullDescription:
          'Красная площадь — сердце Москвы, объект Всемирного наследия ЮНЕСКО.',
      address: 'Красная площадь, Москва',
      imageUrl:
          'https://images.unsplash.com/photo-1520106212292-deac2c9ce2f0?w=600&q=80',
    ),
    Place(
      id: '11',
      name: 'Петергоф',
      categoryId: 'park',
      shortDescription:
          'Дворцово-парковый ансамбль с знаменитыми фонтанами и парадными аллеями.',
      fullDescription:
          'Петергоф — музей-заповедник с фонтанами, дворцами и парками на берегу Финского залива.',
      address: 'г. Петергоф, Санкт-Петербург',
      imageUrl:
          'https://images.unsplash.com/photo-1596484552834-6a58f304ebc0?w=600&q=80',
    ),
    Place(
      id: '12',
      name: 'Сад Эрмитаж',
      categoryId: 'park',
      shortDescription:
          'Уютный сквер в центре города с фонтанами, скамейками и зелёными аллеями.',
      fullDescription:
          'Сад Эрмитаж — тихий уголок для прогулок в центре Санкт-Петербурга.',
      address: 'ул. Садовая, Санкт-Петербург',
      imageUrl:
          'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=600&q=80',
    ),
  ];

  @override
  Future<List<Category>> getCategories() async {
    return List.unmodifiable(categories);
  }

  @override
  Future<List<Place>> getPlaces() async {
    return List.unmodifiable(_places);
  }

  @override
  Future<Place?> getPlaceById(String id) async {
    for (final place in _places) {
      if (place.id == id) return place;
    }
    return null;
  }

  static Category? categoryById(String id) {
    for (final category in categories) {
      if (category.id == id) return category;
    }
    return null;
  }
}
