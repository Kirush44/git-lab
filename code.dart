final class MyItem {
  const MyItem({
    required this.id,
    required this.somethins
  });

  final int id;
  final double somethins;
}

class MyBascket {
  MyBascket({
    Iterable<MyItem> items = const [],
  }) : _items = {} {
    addItems(items);
  }

  MyBascket.copy(MyBascket other)
    : _items = Map.of(other._items);

  final Map<int, MyItem> _items;

  Iterable<MyItem> get items => _items.values;


  Iterable<MyItem> get all sync* {
    yield* items;
  }

  MyItem? itemAt(int index) {
    if (index < 0 || index >= _items.length) return null;
    return items.elementAt(index);
  }

  void addItem(MyItem item) {
    final id = item.id;
    final existing = _items[id];
    if (existing == null) {
      _items[id] = item;
      return;
    }
    
    _items[id] = .new(
      id: id, 
      somethins: item.somethins + _items[id]!.somethins
    );
  }

  void addItems(Iterable<MyItem> items) {
    for (final item in items) {
      addItem(item);
    }
  }


  void removeItem(int id) {
    _items.remove(id);
  }

}
