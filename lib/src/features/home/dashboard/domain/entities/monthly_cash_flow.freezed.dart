// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monthly_cash_flow.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthlyCashFlow {

 String get month; double get credit; double get debit;
/// Create a copy of MonthlyCashFlow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyCashFlowCopyWith<MonthlyCashFlow> get copyWith => _$MonthlyCashFlowCopyWithImpl<MonthlyCashFlow>(this as MonthlyCashFlow, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyCashFlow&&(identical(other.month, month) || other.month == month)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.debit, debit) || other.debit == debit));
}


@override
int get hashCode => Object.hash(runtimeType,month,credit,debit);

@override
String toString() {
  return 'MonthlyCashFlow(month: $month, credit: $credit, debit: $debit)';
}


}

/// @nodoc
abstract mixin class $MonthlyCashFlowCopyWith<$Res>  {
  factory $MonthlyCashFlowCopyWith(MonthlyCashFlow value, $Res Function(MonthlyCashFlow) _then) = _$MonthlyCashFlowCopyWithImpl;
@useResult
$Res call({
 String month, double credit, double debit
});




}
/// @nodoc
class _$MonthlyCashFlowCopyWithImpl<$Res>
    implements $MonthlyCashFlowCopyWith<$Res> {
  _$MonthlyCashFlowCopyWithImpl(this._self, this._then);

  final MonthlyCashFlow _self;
  final $Res Function(MonthlyCashFlow) _then;

/// Create a copy of MonthlyCashFlow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? credit = null,Object? debit = null,}) {
  return _then(_self.copyWith(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as double,debit: null == debit ? _self.debit : debit // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthlyCashFlow].
extension MonthlyCashFlowPatterns on MonthlyCashFlow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( MonthlyCashFlowModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case MonthlyCashFlowModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( MonthlyCashFlowModel value)  $default,){
final _that = this;
switch (_that) {
case MonthlyCashFlowModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( MonthlyCashFlowModel value)?  $default,){
final _that = this;
switch (_that) {
case MonthlyCashFlowModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String month,  double credit,  double debit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case MonthlyCashFlowModel() when $default != null:
return $default(_that.month,_that.credit,_that.debit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String month,  double credit,  double debit)  $default,) {final _that = this;
switch (_that) {
case MonthlyCashFlowModel():
return $default(_that.month,_that.credit,_that.debit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String month,  double credit,  double debit)?  $default,) {final _that = this;
switch (_that) {
case MonthlyCashFlowModel() when $default != null:
return $default(_that.month,_that.credit,_that.debit);case _:
  return null;

}
}

}

/// @nodoc


class MonthlyCashFlowModel extends MonthlyCashFlow {
  const MonthlyCashFlowModel({required this.month, required this.credit, required this.debit}): super._();
  

@override final  String month;
@override final  double credit;
@override final  double debit;

/// Create a copy of MonthlyCashFlow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyCashFlowModelCopyWith<MonthlyCashFlowModel> get copyWith => _$MonthlyCashFlowModelCopyWithImpl<MonthlyCashFlowModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyCashFlowModel&&(identical(other.month, month) || other.month == month)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.debit, debit) || other.debit == debit));
}


@override
int get hashCode => Object.hash(runtimeType,month,credit,debit);

@override
String toString() {
  return 'MonthlyCashFlow(month: $month, credit: $credit, debit: $debit)';
}


}

/// @nodoc
abstract mixin class $MonthlyCashFlowModelCopyWith<$Res> implements $MonthlyCashFlowCopyWith<$Res> {
  factory $MonthlyCashFlowModelCopyWith(MonthlyCashFlowModel value, $Res Function(MonthlyCashFlowModel) _then) = _$MonthlyCashFlowModelCopyWithImpl;
@override @useResult
$Res call({
 String month, double credit, double debit
});




}
/// @nodoc
class _$MonthlyCashFlowModelCopyWithImpl<$Res>
    implements $MonthlyCashFlowModelCopyWith<$Res> {
  _$MonthlyCashFlowModelCopyWithImpl(this._self, this._then);

  final MonthlyCashFlowModel _self;
  final $Res Function(MonthlyCashFlowModel) _then;

/// Create a copy of MonthlyCashFlow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? credit = null,Object? debit = null,}) {
  return _then(MonthlyCashFlowModel(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as String,credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as double,debit: null == debit ? _self.debit : debit // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
