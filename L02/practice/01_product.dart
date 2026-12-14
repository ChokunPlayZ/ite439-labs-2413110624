class Product {
  // fields
  final String id;
  final String name;
  final double price;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0
  });

  String shippingLabel() {
    return price >= 1000 ? 'ส่งฟรี' : 'ค่าจัดส่ง 50 บาท';
  }

  @override
  String toString() => 'Product($id) $name ${price.toStringAsFixed(2)} บาท';

  bool get isInStock => stock > 0;

  String get priceWithVat => (price * 1.07).toStringAsFixed(2);
}

class Book extends Product {
  final String author;

  Book({
    required String id,
    required String name,
    required double price,
    required this.author,
    int stock = 0
  }) : super(id: id, name: name, price: price, stock: stock);

  @override
  String shippingLabel() {
    return 'ค่าจัดส่งหนังสือ 30 บาท';
  }

  @override
  String toString() => 'Book($id) $name by $author ${price.toStringAsFixed(2)} บาท';
}

void main() {
  // create a product instance
  final mouse = Product(
    id: 'P001',
    name: 'Wireless Mouse',
    price: 29.99,
    stock: 100
  );

  final laptop = Product(
    id: 'P002',
    name: 'Laptop',
    price: 999.99,
    stock: 50
  );

  print(mouse.name);
  print(laptop.price);
  print(mouse.stock);

  print(mouse);
  print(laptop.shippingLabel());

  print(mouse.isInStock);
  print(laptop.priceWithVat);

  final book = Book(author: 'J.K. Rowling', id: 'B001', name: 'Harry Potter', price: 19.99, stock: 200);
  print(book.isInStock);

}

