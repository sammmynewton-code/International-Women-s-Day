import 'package:equatable/equatable.dart';

class HomeItem extends Equatable {
  final String id;
  final String title;
  final String description;
  final String category;
  final String imageUrl;

  const HomeItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.imageUrl,
  });

  @override
  List<Object?> get props => [id, title, description, category, imageUrl];
}
