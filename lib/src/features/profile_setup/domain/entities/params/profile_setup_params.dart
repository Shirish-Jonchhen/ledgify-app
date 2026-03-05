import 'package:equatable/equatable.dart';

class ProfileSetupParams extends Equatable {
  final String name;
  final String companyName;

  const ProfileSetupParams({
    required this.name,
    required this.companyName,
  });

  @override
  List<Object?> get props => [name, companyName];
}