class Book {
  String title;
  String author;
  double price;

  // Constructor
  Book(this.title, this.author, this.price);

  // Method to calculate discounted price
  double discountedPrice(double discountPercent) {
    double discount = price * (discountPercent / 100);
    return price - discount;
  }

  // Method to display book details
  void displayDetails(double discountPercent) {
    print('----------------------------');
    print('Title  : $title');
    print('Author : $author');
    print('Price  : \$${price.toStringAsFixed(2)}');
    print('After ${discountPercent}% Discount: \$${discountedPrice(discountPercent).toStringAsFixed(2)}');
  }
}

void main() {
  Book book1 = Book('Flutter in Action', 'Eric Windmill', 49.99);
  Book book2 = Book('Clean Code', 'Robert C. Martin', 35.00);

  print('========== Book Details ==========');
  book1.displayDetails(10); // 10% discount
  book2.displayDetails(20); // 20% discount
  print('----------------------------');
}