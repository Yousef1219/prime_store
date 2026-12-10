import 'package:equatable/equatable.dart';

class AppUser extends Equatable {
  const AppUser({
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phone = '',
  });

  final String firstName;
  final String lastName;
  final String email;
  final String phone;

  String get fullName => '$firstName $lastName'.trim();

  String get initials {
    final first = firstName.isNotEmpty ? firstName[0] : '';
    final last = lastName.isNotEmpty ? lastName[0] : '';
    return '$first$last'.toUpperCase();
  }

  @override
  List<Object?> get props => [firstName, lastName, email, phone];
}
