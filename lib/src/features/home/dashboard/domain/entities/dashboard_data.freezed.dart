// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardData {

 double get totalBalance; double get toReceive; double get toGive; Map<String, double> get analytics; List<MonthlyCashFlow> get cashFlow; List<RecentTransaction> get recentTransactions; String get analyticsMonthName; double get growthPercentage;
/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardDataCopyWith<DashboardData> get copyWith => _$DashboardDataCopyWithImpl<DashboardData>(this as DashboardData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardData&&(identical(other.totalBalance, totalBalance) || other.totalBalance == totalBalance)&&(identical(other.toReceive, toReceive) || other.toReceive == toReceive)&&(identical(other.toGive, toGive) || other.toGive == toGive)&&const DeepCollectionEquality().equals(other.analytics, analytics)&&const DeepCollectionEquality().equals(other.cashFlow, cashFlow)&&const DeepCollectionEquality().equals(other.recentTransactions, recentTransactions)&&(identical(other.analyticsMonthName, analyticsMonthName) || other.analyticsMonthName == analyticsMonthName)&&(identical(other.growthPercentage, growthPercentage) || other.growthPercentage == growthPercentage));
}


@override
int get hashCode => Object.hash(runtimeType,totalBalance,toReceive,toGive,const DeepCollectionEquality().hash(analytics),const DeepCollectionEquality().hash(cashFlow),const DeepCollectionEquality().hash(recentTransactions),analyticsMonthName,growthPercentage);

@override
String toString() {
  return 'DashboardData(totalBalance: $totalBalance, toReceive: $toReceive, toGive: $toGive, analytics: $analytics, cashFlow: $cashFlow, recentTransactions: $recentTransactions, analyticsMonthName: $analyticsMonthName, growthPercentage: $growthPercentage)';
}


}

/// @nodoc
abstract mixin class $DashboardDataCopyWith<$Res>  {
  factory $DashboardDataCopyWith(DashboardData value, $Res Function(DashboardData) _then) = _$DashboardDataCopyWithImpl;
@useResult
$Res call({
 double totalBalance, double toReceive, double toGive, Map<String, double> analytics, List<MonthlyCashFlow> cashFlow, List<RecentTransaction> recentTransactions, String analyticsMonthName, double growthPercentage
});




}
/// @nodoc
class _$DashboardDataCopyWithImpl<$Res>
    implements $DashboardDataCopyWith<$Res> {
  _$DashboardDataCopyWithImpl(this._self, this._then);

  final DashboardData _self;
  final $Res Function(DashboardData) _then;

/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalBalance = null,Object? toReceive = null,Object? toGive = null,Object? analytics = null,Object? cashFlow = null,Object? recentTransactions = null,Object? analyticsMonthName = null,Object? growthPercentage = null,}) {
  return _then(_self.copyWith(
totalBalance: null == totalBalance ? _self.totalBalance : totalBalance // ignore: cast_nullable_to_non_nullable
as double,toReceive: null == toReceive ? _self.toReceive : toReceive // ignore: cast_nullable_to_non_nullable
as double,toGive: null == toGive ? _self.toGive : toGive // ignore: cast_nullable_to_non_nullable
as double,analytics: null == analytics ? _self.analytics : analytics // ignore: cast_nullable_to_non_nullable
as Map<String, double>,cashFlow: null == cashFlow ? _self.cashFlow : cashFlow // ignore: cast_nullable_to_non_nullable
as List<MonthlyCashFlow>,recentTransactions: null == recentTransactions ? _self.recentTransactions : recentTransactions // ignore: cast_nullable_to_non_nullable
as List<RecentTransaction>,analyticsMonthName: null == analyticsMonthName ? _self.analyticsMonthName : analyticsMonthName // ignore: cast_nullable_to_non_nullable
as String,growthPercentage: null == growthPercentage ? _self.growthPercentage : growthPercentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardData].
extension DashboardDataPatterns on DashboardData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( DashboardDataModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case DashboardDataModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( DashboardDataModel value)  $default,){
final _that = this;
switch (_that) {
case DashboardDataModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( DashboardDataModel value)?  $default,){
final _that = this;
switch (_that) {
case DashboardDataModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double totalBalance,  double toReceive,  double toGive,  Map<String, double> analytics,  List<MonthlyCashFlow> cashFlow,  List<RecentTransaction> recentTransactions,  String analyticsMonthName,  double growthPercentage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case DashboardDataModel() when $default != null:
return $default(_that.totalBalance,_that.toReceive,_that.toGive,_that.analytics,_that.cashFlow,_that.recentTransactions,_that.analyticsMonthName,_that.growthPercentage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double totalBalance,  double toReceive,  double toGive,  Map<String, double> analytics,  List<MonthlyCashFlow> cashFlow,  List<RecentTransaction> recentTransactions,  String analyticsMonthName,  double growthPercentage)  $default,) {final _that = this;
switch (_that) {
case DashboardDataModel():
return $default(_that.totalBalance,_that.toReceive,_that.toGive,_that.analytics,_that.cashFlow,_that.recentTransactions,_that.analyticsMonthName,_that.growthPercentage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double totalBalance,  double toReceive,  double toGive,  Map<String, double> analytics,  List<MonthlyCashFlow> cashFlow,  List<RecentTransaction> recentTransactions,  String analyticsMonthName,  double growthPercentage)?  $default,) {final _that = this;
switch (_that) {
case DashboardDataModel() when $default != null:
return $default(_that.totalBalance,_that.toReceive,_that.toGive,_that.analytics,_that.cashFlow,_that.recentTransactions,_that.analyticsMonthName,_that.growthPercentage);case _:
  return null;

}
}

}

/// @nodoc


class DashboardDataModel extends DashboardData {
  const DashboardDataModel({required this.totalBalance, required this.toReceive, required this.toGive, required final  Map<String, double> analytics, required final  List<MonthlyCashFlow> cashFlow, required final  List<RecentTransaction> recentTransactions, required this.analyticsMonthName, this.growthPercentage = 0.0}): _analytics = analytics,_cashFlow = cashFlow,_recentTransactions = recentTransactions,super._();
  

@override final  double totalBalance;
@override final  double toReceive;
@override final  double toGive;
 final  Map<String, double> _analytics;
@override Map<String, double> get analytics {
  if (_analytics is EqualUnmodifiableMapView) return _analytics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_analytics);
}

 final  List<MonthlyCashFlow> _cashFlow;
@override List<MonthlyCashFlow> get cashFlow {
  if (_cashFlow is EqualUnmodifiableListView) return _cashFlow;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cashFlow);
}

 final  List<RecentTransaction> _recentTransactions;
@override List<RecentTransaction> get recentTransactions {
  if (_recentTransactions is EqualUnmodifiableListView) return _recentTransactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentTransactions);
}

@override final  String analyticsMonthName;
@override@JsonKey() final  double growthPercentage;

/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardDataModelCopyWith<DashboardDataModel> get copyWith => _$DashboardDataModelCopyWithImpl<DashboardDataModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardDataModel&&(identical(other.totalBalance, totalBalance) || other.totalBalance == totalBalance)&&(identical(other.toReceive, toReceive) || other.toReceive == toReceive)&&(identical(other.toGive, toGive) || other.toGive == toGive)&&const DeepCollectionEquality().equals(other._analytics, _analytics)&&const DeepCollectionEquality().equals(other._cashFlow, _cashFlow)&&const DeepCollectionEquality().equals(other._recentTransactions, _recentTransactions)&&(identical(other.analyticsMonthName, analyticsMonthName) || other.analyticsMonthName == analyticsMonthName)&&(identical(other.growthPercentage, growthPercentage) || other.growthPercentage == growthPercentage));
}


@override
int get hashCode => Object.hash(runtimeType,totalBalance,toReceive,toGive,const DeepCollectionEquality().hash(_analytics),const DeepCollectionEquality().hash(_cashFlow),const DeepCollectionEquality().hash(_recentTransactions),analyticsMonthName,growthPercentage);

@override
String toString() {
  return 'DashboardData(totalBalance: $totalBalance, toReceive: $toReceive, toGive: $toGive, analytics: $analytics, cashFlow: $cashFlow, recentTransactions: $recentTransactions, analyticsMonthName: $analyticsMonthName, growthPercentage: $growthPercentage)';
}


}

/// @nodoc
abstract mixin class $DashboardDataModelCopyWith<$Res> implements $DashboardDataCopyWith<$Res> {
  factory $DashboardDataModelCopyWith(DashboardDataModel value, $Res Function(DashboardDataModel) _then) = _$DashboardDataModelCopyWithImpl;
@override @useResult
$Res call({
 double totalBalance, double toReceive, double toGive, Map<String, double> analytics, List<MonthlyCashFlow> cashFlow, List<RecentTransaction> recentTransactions, String analyticsMonthName, double growthPercentage
});




}
/// @nodoc
class _$DashboardDataModelCopyWithImpl<$Res>
    implements $DashboardDataModelCopyWith<$Res> {
  _$DashboardDataModelCopyWithImpl(this._self, this._then);

  final DashboardDataModel _self;
  final $Res Function(DashboardDataModel) _then;

/// Create a copy of DashboardData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalBalance = null,Object? toReceive = null,Object? toGive = null,Object? analytics = null,Object? cashFlow = null,Object? recentTransactions = null,Object? analyticsMonthName = null,Object? growthPercentage = null,}) {
  return _then(DashboardDataModel(
totalBalance: null == totalBalance ? _self.totalBalance : totalBalance // ignore: cast_nullable_to_non_nullable
as double,toReceive: null == toReceive ? _self.toReceive : toReceive // ignore: cast_nullable_to_non_nullable
as double,toGive: null == toGive ? _self.toGive : toGive // ignore: cast_nullable_to_non_nullable
as double,analytics: null == analytics ? _self._analytics : analytics // ignore: cast_nullable_to_non_nullable
as Map<String, double>,cashFlow: null == cashFlow ? _self._cashFlow : cashFlow // ignore: cast_nullable_to_non_nullable
as List<MonthlyCashFlow>,recentTransactions: null == recentTransactions ? _self._recentTransactions : recentTransactions // ignore: cast_nullable_to_non_nullable
as List<RecentTransaction>,analyticsMonthName: null == analyticsMonthName ? _self.analyticsMonthName : analyticsMonthName // ignore: cast_nullable_to_non_nullable
as String,growthPercentage: null == growthPercentage ? _self.growthPercentage : growthPercentage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
