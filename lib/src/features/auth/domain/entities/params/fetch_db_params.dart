import 'package:equatable/equatable.dart';

class FetchDbParams extends Equatable {

  final void Function(double progress) onProgress;

  const FetchDbParams({
    required this.onProgress,

  });

  @override
  List<Object?> get props => [onProgress];
}