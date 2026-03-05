// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'expense_category_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExpenseCategoryEntity {

 String get id; String? get organizationId; String get name; bool get isSystem; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of ExpenseCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseCategoryEntityCopyWith<ExpenseCategoryEntity> get copyWith => _$ExpenseCategoryEntityCopyWithImpl<ExpenseCategoryEntity>(this as ExpenseCategoryEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseCategoryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId)&&(identical(other.name, name) || other.name == name)&&(identical(other.isSystem, isSystem) || other.isSystem == isSystem)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,organizationId,name,isSystem,createdAt,updatedAt);

@override
String toString() {
  return 'ExpenseCategoryEntity(id: $id, organizationId: $organizationId, name: $name, isSystem: $isSystem, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ExpenseCategoryEntityCopyWith<$Res>  {
  factory $ExpenseCategoryEntityCopyWith(ExpenseCategoryEntity value, $Res Function(ExpenseCategoryEntity) _then) = _$ExpenseCategoryEntityCopyWithImpl;
@useResult
$Res call({
 String id, String? organizationId, String name, bool isSystem, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$ExpenseCategoryEntityCopyWithImpl<$Res>
    implements $ExpenseCategoryEntityCopyWith<$Res> {
  _$ExpenseCategoryEntityCopyWithImpl(this._self, this._then);

  final ExpenseCategoryEntity _self;
  final $Res Function(ExpenseCategoryEntity) _then;

/// Create a copy of ExpenseCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? organizationId = freezed,Object? name = null,Object? isSystem = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,organizationId: freezed == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExpenseCategoryEntity].
extension ExpenseCategoryEntityPatterns on ExpenseCategoryEntity {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( ExpenseCategoryEntityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case ExpenseCategoryEntityModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( ExpenseCategoryEntityModel value)  $default,){
final _that = this;
switch (_that) {
case ExpenseCategoryEntityModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( ExpenseCategoryEntityModel value)?  $default,){
final _that = this;
switch (_that) {
case ExpenseCategoryEntityModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? organizationId,  String name,  bool isSystem,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case ExpenseCategoryEntityModel() when $default != null:
return $default(_that.id,_that.organizationId,_that.name,_that.isSystem,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? organizationId,  String name,  bool isSystem,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case ExpenseCategoryEntityModel():
return $default(_that.id,_that.organizationId,_that.name,_that.isSystem,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? organizationId,  String name,  bool isSystem,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case ExpenseCategoryEntityModel() when $default != null:
return $default(_that.id,_that.organizationId,_that.name,_that.isSystem,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class ExpenseCategoryEntityModel extends ExpenseCategoryEntity {
  const ExpenseCategoryEntityModel({required this.id, this.organizationId, required this.name, this.isSystem = false, this.createdAt, this.updatedAt}): super._();
  

@override final  String id;
@override final  String? organizationId;
@override final  String name;
@override@JsonKey() final  bool isSystem;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of ExpenseCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExpenseCategoryEntityModelCopyWith<ExpenseCategoryEntityModel> get copyWith => _$ExpenseCategoryEntityModelCopyWithImpl<ExpenseCategoryEntityModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExpenseCategoryEntityModel&&(identical(other.id, id) || other.id == id)&&(identical(other.organizationId, organizationId) || other.organizationId == organizationId)&&(identical(other.name, name) || other.name == name)&&(identical(other.isSystem, isSystem) || other.isSystem == isSystem)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,organizationId,name,isSystem,createdAt,updatedAt);

@override
String toString() {
  return 'ExpenseCategoryEntity(id: $id, organizationId: $organizationId, name: $name, isSystem: $isSystem, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ExpenseCategoryEntityModelCopyWith<$Res> implements $ExpenseCategoryEntityCopyWith<$Res> {
  factory $ExpenseCategoryEntityModelCopyWith(ExpenseCategoryEntityModel value, $Res Function(ExpenseCategoryEntityModel) _then) = _$ExpenseCategoryEntityModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String? organizationId, String name, bool isSystem, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$ExpenseCategoryEntityModelCopyWithImpl<$Res>
    implements $ExpenseCategoryEntityModelCopyWith<$Res> {
  _$ExpenseCategoryEntityModelCopyWithImpl(this._self, this._then);

  final ExpenseCategoryEntityModel _self;
  final $Res Function(ExpenseCategoryEntityModel) _then;

/// Create a copy of ExpenseCategoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? organizationId = freezed,Object? name = null,Object? isSystem = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(ExpenseCategoryEntityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,organizationId: freezed == organizationId ? _self.organizationId : organizationId // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isSystem: null == isSystem ? _self.isSystem : isSystem // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
