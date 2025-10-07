class Item {
  String imgPath;
  double price;
  String location;
  String name;
  Item({required this.imgPath,required this.name, required this.price,this.location='Main Branch'});
}

List clouses = [
  Item(imgPath: 'assets/imgs/images (9).jpg',name: 'prodict 1', price: 12.99,location: 'Nour Store'),
  Item(imgPath: 'assets/imgs/images (11).jpg',name: 'prodict 2', price: 18.99),
  Item(imgPath: 'assets/imgs/images (12).jpg',name: 'product 3', price: 12.99),
  Item(imgPath: 'assets/imgs/images (10).jpg',name: 'product 4', price: 12.99),
  Item(imgPath: 'assets/imgs/images (13).jpg',name: 'product 5', price: 12.99),
  Item(imgPath: 'assets/imgs/images (1).jpg',name: 'product 6', price: 12.99),
  Item(imgPath: 'assets/imgs/images (2).jpg',name: 'product 7', price: 12.99),
  Item(imgPath: 'assets/imgs/images (3).jpg',name: 'product 8', price: 15.90),
  Item(imgPath: 'assets/imgs/images (4).jpg',name: 'product 9', price: 12.99),
  Item(imgPath: 'assets/imgs/images (5).jpg',name: 'product 10', price: 12.99),
  Item(imgPath: 'assets/imgs/images (6).jpg',name: 'product 11', price: 12.99),
  Item(imgPath: 'assets/imgs/images (7).jpg',name: 'product 12', price: 12.99),
  Item(imgPath: 'assets/imgs/images (8).jpg',name: 'product 13', price: 12.99),
  Item(imgPath: 'assets/imgs/images.jpg',name: 'product 14', price: 12.99),
  Item(imgPath: 'assets/imgs/download.jpg',name: 'product 15', price: 12.99),
];
