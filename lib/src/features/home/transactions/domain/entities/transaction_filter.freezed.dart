// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionFilter {

 DateTime? get startDate; DateTime? get endDate; List<String>? get transactionTypes; bool? get isFullyPaid; List<String>? get paymentModes; String? get partyId; double? get minAmount; double? get maxAmount; List<String>? get bankIds; List<String>? get walletIds; String? get dateRangePreset;
/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFilterCopyWith<TransactionFilter> get copyWith => _$TransactionFilterCopyWithImpl<TransactionFilter>(this as TransactionFilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFilter&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&const DeepCollectionEquality().equals(other.transactionTypes, transactionTypes)&&(identical(other.isFullyPaid, isFullyPaid) || other.isFullyPaid == isFullyPaid)&&const DeepCollectionEquality().equals(other.paymentModes, paymentModes)&&(identical(other.partyId, partyId) || other.partyId == partyId)&&(identical(other.minAmount, minAmount) || other.minAmount == minAmount)&&(identical(other.maxAmount, maxAmount) || other.maxAmount == maxAmount)&&const DeepCollectionEquality().equals(other.bankIds, bankIds)&&const DeepCollectionEquality().equals(other.walletIds, walletIds)&&(identical(other.dateRangePreset, dateRangePreset) || other.dateRangePreset == dateRangePreset));
}


@override
int get hashCode => Object.hash(runtimeType,startDate,endDate,const DeepCollectionEquality().hash(transactionTypes),isFullyPaid,const DeepCollectionEquality().hash(paymentModes),partyId,minAmount,maxAmount,const DeepCollectionEquality().hash(bankIds),const DeepCollectionEquality().hash(walletIds),dateRangePreset);

@override
String toString() {
  return 'TransactionFilter(startDate: $startDate, endDate: $endDate, transactionTypes: $transactionTypes, isFullyPaid: $isFullyPaid, paymentModes: $paymentModes, partyId: $partyId, minAmount: $minAmount, maxAmount: $maxAmount, bankIds: $bankIds, walletIds: $walletIds, dateRangePreset: $dateRangePreset)';
}


}

/// @nodoc
abstract mixin class $TransactionFilterCopyWith<$Res>  {
  factory $TransactionFilterCopyWith(TransactionFilter value, $Res Function(TransactionFilter) _then) = _$TransactionFilterCopyWithImpl;
@useResult
$Res call({
 DateTime? startDate, DateTime? endDate, List<String>? transactionTypes, bool? isFullyPaid, List<String>? paymentModes, String? partyId, double? minAmount, double? maxAmount, List<String>? bankIds, List<String>? walletIds, String? dateRangePreset
});




}
/// @nodoc
class _$TransactionFilterCopyWithImpl<$Res>
    implements $TransactionFilterCopyWith<$Res> {
  _$TransactionFilterCopyWithImpl(this._self, this._then);

  final TransactionFilter _self;
  final $Res Function(TransactionFilter) _then;

/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startDate = freezed,Object? endDate = freezed,Object? transactionTypes = freezed,Object? isFullyPaid = freezed,Object? paymentModes = freezed,Object? partyId = freezed,Object? minAmount = freezed,Object? maxAmount = freezed,Object? bankIds = freezed,Object? walletIds = freezed,Object? dateRangePreset = freezed,}) {
  return _then(_self.copyWith(
startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,transactionTypes: freezed == transactionTypes ? _self.transactionTypes : transactionTypes // ignore: cast_nullable_to_non_nullable
as List<String>?,isFullyPaid: freezed == isFullyPaid ? _self.isFullyPaid : isFullyPaid // ignore: cast_nullable_to_non_nullable
as bool?,paymentModes: freezed == paymentModes ? _self.paymentModes : paymentModes // ignore: cast_nullable_to_non_nullable
as List<String>?,partyId: freezed == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String?,minAmount: freezed == minAmount ? _self.minAmount : minAmount // ignore: cast_nullable_to_non_nullable
as double?,maxAmount: freezed == maxAmount ? _self.maxAmount : maxAmount // ignore: cast_nullable_to_non_nullable
as double?,bankIds: freezed == bankIds ? _self.bankIds : bankIds // ignore: cast_nullable_to_non_nullable
as List<String>?,walletIds: freezed == walletIds ? _self.walletIds : walletIds // ignore: cast_nullable_to_non_nullable
as List<String>?,dateRangePreset: freezed == dateRangePreset ? _self.dateRangePreset : dateRangePreset // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionFilter].
extension TransactionFilterPatterns on TransactionFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionFilter value)  $default,){
final _that = this;
switch (_that) {
case _TransactionFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionFilter value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? startDate,  DateTime? endDate,  List<String>? transactionTypes,  bool? isFullyPaid,  List<String>? paymentModes,  String? partyId,  double? minAmount,  double? maxAmount,  List<String>? bankIds,  List<String>? walletIds,  String? dateRangePreset)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionFilter() when $default != null:
return $default(_that.startDate,_that.endDate,_that.transactionTypes,_that.isFullyPaid,_that.paymentModes,_that.partyId,_that.minAmount,_that.maxAmount,_that.bankIds,_that.walletIds,_that.dateRangePreset);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? startDate,  DateTime? endDate,  List<String>? transactionTypes,  bool? isFullyPaid,  List<String>? paymentModes,  String? partyId,  double? minAmount,  double? maxAmount,  List<String>? bankIds,  List<String>? walletIds,  String? dateRangePreset)  $default,) {final _that = this;
switch (_that) {
case _TransactionFilter():
return $default(_that.startDate,_that.endDate,_that.transactionTypes,_that.isFullyPaid,_that.paymentModes,_that.partyId,_that.minAmount,_that.maxAmount,_that.bankIds,_that.walletIds,_that.dateRangePreset);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? startDate,  DateTime? endDate,  List<String>? transactionTypes,  bool? isFullyPaid,  List<String>? paymentModes,  String? partyId,  double? minAmount,  double? maxAmount,  List<String>? bankIds,  List<String>? walletIds,  String? dateRangePreset)?  $default,) {final _that = this;
switch (_that) {
case _TransactionFilter() when $default != null:
return $default(_that.startDate,_that.endDate,_that.transactionTypes,_that.isFullyPaid,_that.paymentModes,_that.partyId,_that.minAmount,_that.maxAmount,_that.bankIds,_that.walletIds,_that.dateRangePreset);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionFilter implements TransactionFilter {
  const _TransactionFilter({this.startDate, this.endDate, final  List<String>? transactionTypes, this.isFullyPaid, final  List<String>? paymentModes, this.partyId, this.minAmount, this.maxAmount, final  List<String>? bankIds, final  List<String>? walletIds, this.dateRangePreset}): _transactionTypes = transactionTypes,_paymentModes = paymentModes,_bankIds = bankIds,_walletIds = walletIds;
  

@override final  DateTime? startDate;
@override final  DateTime? endDate;
 final  List<String>? _transactionTypes;
@override List<String>? get transactionTypes {
  final value = _transactionTypes;
  if (value == null) return null;
  if (_transactionTypes is EqualUnmodifiableListView) return _transactionTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? isFullyPaid;
 final  List<String>? _paymentModes;
@override List<String>? get paymentModes {
  final value = _paymentModes;
  if (value == null) return null;
  if (_paymentModes is EqualUnmodifiableListView) return _paymentModes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? partyId;
@override final  double? minAmount;
@override final  double? maxAmount;
 final  List<String>? _bankIds;
@override List<String>? get bankIds {
  final value = _bankIds;
  if (value == null) return null;
  if (_bankIds is EqualUnmodifiableListView) return _bankIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _walletIds;
@override List<String>? get walletIds {
  final value = _walletIds;
  if (value == null) return null;
  if (_walletIds is EqualUnmodifiableListView) return _walletIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? dateRangePreset;

/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionFilterCopyWith<_TransactionFilter> get copyWith => __$TransactionFilterCopyWithImpl<_TransactionFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionFilter&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&const DeepCollectionEquality().equals(other._transactionTypes, _transactionTypes)&&(identical(other.isFullyPaid, isFullyPaid) || other.isFullyPaid == isFullyPaid)&&const DeepCollectionEquality().equals(other._paymentModes, _paymentModes)&&(identical(other.partyId, partyId) || other.partyId == partyId)&&(identical(other.minAmount, minAmount) || other.minAmount == minAmount)&&(identical(other.maxAmount, maxAmount) || other.maxAmount == maxAmount)&&const DeepCollectionEquality().equals(other._bankIds, _bankIds)&&const DeepCollectionEquality().equals(other._walletIds, _walletIds)&&(identical(other.dateRangePreset, dateRangePreset) || other.dateRangePreset == dateRangePreset));
}


@override
int get hashCode => Object.hash(runtimeType,startDate,endDate,const DeepCollectionEquality().hash(_transactionTypes),isFullyPaid,const DeepCollectionEquality().hash(_paymentModes),partyId,minAmount,maxAmount,const DeepCollectionEquality().hash(_bankIds),const DeepCollectionEquality().hash(_walletIds),dateRangePreset);

@override
String toString() {
  return 'TransactionFilter(startDate: $startDate, endDate: $endDate, transactionTypes: $transactionTypes, isFullyPaid: $isFullyPaid, paymentModes: $paymentModes, partyId: $partyId, minAmount: $minAmount, maxAmount: $maxAmount, bankIds: $bankIds, walletIds: $walletIds, dateRangePreset: $dateRangePreset)';
}


}

/// @nodoc
abstract mixin class _$TransactionFilterCopyWith<$Res> implements $TransactionFilterCopyWith<$Res> {
  factory _$TransactionFilterCopyWith(_TransactionFilter value, $Res Function(_TransactionFilter) _then) = __$TransactionFilterCopyWithImpl;
@override @useResult
$Res call({
 DateTime? startDate, DateTime? endDate, List<String>? transactionTypes, bool? isFullyPaid, List<String>? paymentModes, String? partyId, double? minAmount, double? maxAmount, List<String>? bankIds, List<String>? walletIds, String? dateRangePreset
});




}
/// @nodoc
class __$TransactionFilterCopyWithImpl<$Res>
    implements _$TransactionFilterCopyWith<$Res> {
  __$TransactionFilterCopyWithImpl(this._self, this._then);

  final _TransactionFilter _self;
  final $Res Function(_TransactionFilter) _then;

/// Create a copy of TransactionFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startDate = freezed,Object? endDate = freezed,Object? transactionTypes = freezed,Object? isFullyPaid = freezed,Object? paymentModes = freezed,Object? partyId = freezed,Object? minAmount = freezed,Object? maxAmount = freezed,Object? bankIds = freezed,Object? walletIds = freezed,Object? dateRangePreset = freezed,}) {
  return _then(_TransactionFilter(
startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,transactionTypes: freezed == transactionTypes ? _self._transactionTypes : transactionTypes // ignore: cast_nullable_to_non_nullable
as List<String>?,isFullyPaid: freezed == isFullyPaid ? _self.isFullyPaid : isFullyPaid // ignore: cast_nullable_to_non_nullable
as bool?,paymentModes: freezed == paymentModes ? _self._paymentModes : paymentModes // ignore: cast_nullable_to_non_nullable
as List<String>?,partyId: freezed == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String?,minAmount: freezed == minAmount ? _self.minAmount : minAmount // ignore: cast_nullable_to_non_nullable
as double?,maxAmount: freezed == maxAmount ? _self.maxAmount : maxAmount // ignore: cast_nullable_to_non_nullable
as double?,bankIds: freezed == bankIds ? _self._bankIds : bankIds // ignore: cast_nullable_to_non_nullable
as List<String>?,walletIds: freezed == walletIds ? _self._walletIds : walletIds // ignore: cast_nullable_to_non_nullable
as List<String>?,dateRangePreset: freezed == dateRangePreset ? _self.dateRangePreset : dateRangePreset // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
