import 'package:equatable/equatable.dart';

class Brand extends Equatable {
  const Brand({required this.id, required this.name, required this.tagline});

  final String id;
  final String name;
  final String tagline;

  @override
  List<Object?> get props => [id, name, tagline];
}
