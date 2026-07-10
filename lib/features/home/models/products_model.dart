import 'package:furniture_shop/core/styles/images/app_assets.dart';

class ProductsModel {
  final String image, title, category;
  final double price, rating;

  ProductsModel({
    required this.image,
    required this.title,
    required this.category,
    required this.price,
    required this.rating,
  });
}

List<ProductsModel> products = [
  ProductsModel(
    image: AppAssets.chairYellowImage,
    title: "Yellow Chair",
    category: "Armchair",
    price: 9.99,
    rating: 4.0,
  ),
  ProductsModel(
    image: AppAssets.chairBlueImage,
    title: "Modern Chair",
    category: "Armchair",
    price: 12.99,
    rating: 4.98,
  ),
  ProductsModel(
    image: AppAssets.chairCoffeeImage,
    title: "Minimalist Chair",
    category: "Armchair",
    price: 24.99,
    rating: 5.0,
  ),
  ProductsModel(
    image: AppAssets.chairBrownImage,
    title: "Brown Chair",
    category: "Armchair",
    price: 21.00,
    rating: 4.99,
  ),
];
