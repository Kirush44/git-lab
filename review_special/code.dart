/// Код содержит базовое описание корзины [MyBascket] товаров [MyItem]
/// Для удобства работы, [MyBascket] является мутабельным объектом
/// Это позволяет описать стейт в том же месте, избегая постоянных копирований, создания отдельный контроллеров ревизий и тп

/// Шаблон некого товара
/// [id] - уникальный индекс объекта в любом бд
/// [somethins] - пример данных
final class MyItem {
  const MyItem({
    required this.id,
    required this.somethins
  });

  final int id;
  static const keyId = "id";

  final double somethins;
  static const keySomethins = "somethins";

  /// ------- методы ентити -------
  Map<String, dynamic> toJSON() {
    return {
      keyId: id,
      keySomethins: somethins
    };
  }

  /// Статический метод создания объекта.
  /// писать дополнительный ошибки [json[keyId] ?? throw ...] не нужно.
  /// если данные null или иного типа, код итак выдаст ошибку
  static MyItem fromJSON(Map<String, dynamic> json) {
    return MyItem(
      id: json[keyId],
      somethins: (json[keySomethins] as num).toDouble()
    );
  }


  /// ------- Переопределение -------
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    /// если другой тип, то 100% не равны
    if (other is! MyItem) return false;

    /// id как гарантия равенства объектов
    return id == other.id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => "$runtimeType($id, somethins: $somethins)";
}


/// Шаблон карзины
/// [items] - список, для удобства поиска, удаления и тп
/// 
/// [revision] - гарантированный способ выявить обновление для случаев:
/// buildWhen: (oldBascket, newBascket) => [oldBascket.revision] != [newBascket.revision]
/// 
/// само число revision не несет четкой информации
class MyBascket {
  MyBascket({
    Iterable<MyItem> items = const [],
  }) : _items = {},
       _revision = 0 {
    addItems(items);
  }

  /// Словарь с id
  final Map<int, MyItem> _items;

  /// счетчик
  int _revision;


  /// быстрое получение
  int get revision => _revision;
  Iterable<MyItem> get items => _items.values;


  /// lazy получение, при маштабировании типов товаров в корзине будет особенно полезно
  Iterable<MyItem> get all sync* {
    yield* items;
  }

  /// получение item по id
  MyItem? itemAt(int index) {
    if (index < 0 || index >= _items.length) return null;
    return items.elementAt(index);
  }

  /// добавление MyItem в _items
  void addItem(MyItem item) {
    final id = item.id;
    final existing = _items[id];
    if (existing == null) {
      _items[id] = item;
      _revision++;
      return;
    }
    
    _ifItemExist(item);
  }

  /// Пример сценария, если добавляем в корзину item, который уже был создан
  void _ifItemExist(MyItem item) {
    _items[item.id] = .new(
      id: item.id, 
      somethins: item.somethins + _items[item.id]!.somethins
    );
  }

  /// Множественное добавление
  void addItems(Iterable<MyItem> items) {
    for (final item in items) {
      addItem(item);
    }
  }


  /// Пример удаления
  void removeItem(int id) {
    if (_items.remove(id) != null) _revision++;
  }

  @override
  String toString() => "$runtimeType($_items)";

}

/// Пример работы 
void main() {
  final json = {
    MyItem.keyId: 1,
    MyItem.keySomethins: 25
  };

  final basket = MyBascket(
    items: [
      .fromJSON(json),
      .new(
        id: 2, 
        somethins: 25
      )
    ]
  );

  basket.addItem(
    .new(
      id: 2, 
      somethins: 10
    )
  );

  basket.removeItem(1);

  /// MyBascket({2: MyItem(2, somethins: 35.0)})
  print(basket);
}
