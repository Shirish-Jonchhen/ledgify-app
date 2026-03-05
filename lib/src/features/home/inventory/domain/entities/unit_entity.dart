import 'package:freezed_annotation/freezed_annotation.dart';

part 'unit_entity.freezed.dart';

@freezed
class UnitEntity with _$UnitEntity {
  const UnitEntity._();
  const factory UnitEntity({
    required String id,
    required String name,
    String? shortName,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = UnitEntityModel;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
