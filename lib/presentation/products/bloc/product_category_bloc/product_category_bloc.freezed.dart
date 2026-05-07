// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_category_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductCategoryEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductCategoryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductCategoryEvent()';
}


}

/// @nodoc
class $ProductCategoryEventCopyWith<$Res>  {
$ProductCategoryEventCopyWith(ProductCategoryEvent _, $Res Function(ProductCategoryEvent) __);
}


/// Adds pattern-matching-related methods to [ProductCategoryEvent].
extension ProductCategoryEventPatterns on ProductCategoryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Create value)?  create,TResult Function( _Update value)?  update,TResult Function( _Delete value)?  delete,TResult Function( _Reset value)?  reser,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Create() when create != null:
return create(_that);case _Update() when update != null:
return update(_that);case _Delete() when delete != null:
return delete(_that);case _Reset() when reser != null:
return reser(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Create value)  create,required TResult Function( _Update value)  update,required TResult Function( _Delete value)  delete,required TResult Function( _Reset value)  reser,}){
final _that = this;
switch (_that) {
case _Create():
return create(_that);case _Update():
return update(_that);case _Delete():
return delete(_that);case _Reset():
return reser(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Create value)?  create,TResult? Function( _Update value)?  update,TResult? Function( _Delete value)?  delete,TResult? Function( _Reset value)?  reser,}){
final _that = this;
switch (_that) {
case _Create() when create != null:
return create(_that);case _Update() when update != null:
return update(_that);case _Delete() when delete != null:
return delete(_that);case _Reset() when reser != null:
return reser(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CategoryProductModel category)?  create,TResult Function( CategoryProductModel category)?  update,TResult Function( CategoryProductModel category)?  delete,TResult Function()?  reser,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Create() when create != null:
return create(_that.category);case _Update() when update != null:
return update(_that.category);case _Delete() when delete != null:
return delete(_that.category);case _Reset() when reser != null:
return reser();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CategoryProductModel category)  create,required TResult Function( CategoryProductModel category)  update,required TResult Function( CategoryProductModel category)  delete,required TResult Function()  reser,}) {final _that = this;
switch (_that) {
case _Create():
return create(_that.category);case _Update():
return update(_that.category);case _Delete():
return delete(_that.category);case _Reset():
return reser();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CategoryProductModel category)?  create,TResult? Function( CategoryProductModel category)?  update,TResult? Function( CategoryProductModel category)?  delete,TResult? Function()?  reser,}) {final _that = this;
switch (_that) {
case _Create() when create != null:
return create(_that.category);case _Update() when update != null:
return update(_that.category);case _Delete() when delete != null:
return delete(_that.category);case _Reset() when reser != null:
return reser();case _:
  return null;

}
}

}

/// @nodoc


class _Create implements ProductCategoryEvent {
  const _Create(this.category);
  

 final  CategoryProductModel category;

/// Create a copy of ProductCategoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCopyWith<_Create> get copyWith => __$CreateCopyWithImpl<_Create>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Create&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'ProductCategoryEvent.create(category: $category)';
}


}

/// @nodoc
abstract mixin class _$CreateCopyWith<$Res> implements $ProductCategoryEventCopyWith<$Res> {
  factory _$CreateCopyWith(_Create value, $Res Function(_Create) _then) = __$CreateCopyWithImpl;
@useResult
$Res call({
 CategoryProductModel category
});




}
/// @nodoc
class __$CreateCopyWithImpl<$Res>
    implements _$CreateCopyWith<$Res> {
  __$CreateCopyWithImpl(this._self, this._then);

  final _Create _self;
  final $Res Function(_Create) _then;

/// Create a copy of ProductCategoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = null,}) {
  return _then(_Create(
null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryProductModel,
  ));
}


}

/// @nodoc


class _Update implements ProductCategoryEvent {
  const _Update(this.category);
  

 final  CategoryProductModel category;

/// Create a copy of ProductCategoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateCopyWith<_Update> get copyWith => __$UpdateCopyWithImpl<_Update>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Update&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'ProductCategoryEvent.update(category: $category)';
}


}

/// @nodoc
abstract mixin class _$UpdateCopyWith<$Res> implements $ProductCategoryEventCopyWith<$Res> {
  factory _$UpdateCopyWith(_Update value, $Res Function(_Update) _then) = __$UpdateCopyWithImpl;
@useResult
$Res call({
 CategoryProductModel category
});




}
/// @nodoc
class __$UpdateCopyWithImpl<$Res>
    implements _$UpdateCopyWith<$Res> {
  __$UpdateCopyWithImpl(this._self, this._then);

  final _Update _self;
  final $Res Function(_Update) _then;

/// Create a copy of ProductCategoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = null,}) {
  return _then(_Update(
null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryProductModel,
  ));
}


}

/// @nodoc


class _Delete implements ProductCategoryEvent {
  const _Delete(this.category);
  

 final  CategoryProductModel category;

/// Create a copy of ProductCategoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteCopyWith<_Delete> get copyWith => __$DeleteCopyWithImpl<_Delete>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Delete&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'ProductCategoryEvent.delete(category: $category)';
}


}

/// @nodoc
abstract mixin class _$DeleteCopyWith<$Res> implements $ProductCategoryEventCopyWith<$Res> {
  factory _$DeleteCopyWith(_Delete value, $Res Function(_Delete) _then) = __$DeleteCopyWithImpl;
@useResult
$Res call({
 CategoryProductModel category
});




}
/// @nodoc
class __$DeleteCopyWithImpl<$Res>
    implements _$DeleteCopyWith<$Res> {
  __$DeleteCopyWithImpl(this._self, this._then);

  final _Delete _self;
  final $Res Function(_Delete) _then;

/// Create a copy of ProductCategoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = null,}) {
  return _then(_Delete(
null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryProductModel,
  ));
}


}

/// @nodoc


class _Reset implements ProductCategoryEvent {
  const _Reset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Reset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductCategoryEvent.reser()';
}


}




/// @nodoc
mixin _$ProductCategoryState {

 ProductCategoryStatus get createStatus; ProductCategoryStatus get updateStatus; ProductCategoryStatus get deleteStatus; String? get message;
/// Create a copy of ProductCategoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductCategoryStateCopyWith<ProductCategoryState> get copyWith => _$ProductCategoryStateCopyWithImpl<ProductCategoryState>(this as ProductCategoryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductCategoryState&&(identical(other.createStatus, createStatus) || other.createStatus == createStatus)&&(identical(other.updateStatus, updateStatus) || other.updateStatus == updateStatus)&&(identical(other.deleteStatus, deleteStatus) || other.deleteStatus == deleteStatus)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,createStatus,updateStatus,deleteStatus,message);

@override
String toString() {
  return 'ProductCategoryState(createStatus: $createStatus, updateStatus: $updateStatus, deleteStatus: $deleteStatus, message: $message)';
}


}

/// @nodoc
abstract mixin class $ProductCategoryStateCopyWith<$Res>  {
  factory $ProductCategoryStateCopyWith(ProductCategoryState value, $Res Function(ProductCategoryState) _then) = _$ProductCategoryStateCopyWithImpl;
@useResult
$Res call({
 ProductCategoryStatus createStatus, ProductCategoryStatus updateStatus, ProductCategoryStatus deleteStatus, String? message
});




}
/// @nodoc
class _$ProductCategoryStateCopyWithImpl<$Res>
    implements $ProductCategoryStateCopyWith<$Res> {
  _$ProductCategoryStateCopyWithImpl(this._self, this._then);

  final ProductCategoryState _self;
  final $Res Function(ProductCategoryState) _then;

/// Create a copy of ProductCategoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createStatus = null,Object? updateStatus = null,Object? deleteStatus = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
createStatus: null == createStatus ? _self.createStatus : createStatus // ignore: cast_nullable_to_non_nullable
as ProductCategoryStatus,updateStatus: null == updateStatus ? _self.updateStatus : updateStatus // ignore: cast_nullable_to_non_nullable
as ProductCategoryStatus,deleteStatus: null == deleteStatus ? _self.deleteStatus : deleteStatus // ignore: cast_nullable_to_non_nullable
as ProductCategoryStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductCategoryState].
extension ProductCategoryStatePatterns on ProductCategoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductCategoryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductCategoryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductCategoryState value)  $default,){
final _that = this;
switch (_that) {
case _ProductCategoryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductCategoryState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductCategoryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductCategoryStatus createStatus,  ProductCategoryStatus updateStatus,  ProductCategoryStatus deleteStatus,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductCategoryState() when $default != null:
return $default(_that.createStatus,_that.updateStatus,_that.deleteStatus,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductCategoryStatus createStatus,  ProductCategoryStatus updateStatus,  ProductCategoryStatus deleteStatus,  String? message)  $default,) {final _that = this;
switch (_that) {
case _ProductCategoryState():
return $default(_that.createStatus,_that.updateStatus,_that.deleteStatus,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductCategoryStatus createStatus,  ProductCategoryStatus updateStatus,  ProductCategoryStatus deleteStatus,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _ProductCategoryState() when $default != null:
return $default(_that.createStatus,_that.updateStatus,_that.deleteStatus,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ProductCategoryState implements ProductCategoryState {
  const _ProductCategoryState({this.createStatus = ProductCategoryStatus.initial, this.updateStatus = ProductCategoryStatus.initial, this.deleteStatus = ProductCategoryStatus.initial, this.message});
  

@override@JsonKey() final  ProductCategoryStatus createStatus;
@override@JsonKey() final  ProductCategoryStatus updateStatus;
@override@JsonKey() final  ProductCategoryStatus deleteStatus;
@override final  String? message;

/// Create a copy of ProductCategoryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductCategoryStateCopyWith<_ProductCategoryState> get copyWith => __$ProductCategoryStateCopyWithImpl<_ProductCategoryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductCategoryState&&(identical(other.createStatus, createStatus) || other.createStatus == createStatus)&&(identical(other.updateStatus, updateStatus) || other.updateStatus == updateStatus)&&(identical(other.deleteStatus, deleteStatus) || other.deleteStatus == deleteStatus)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,createStatus,updateStatus,deleteStatus,message);

@override
String toString() {
  return 'ProductCategoryState(createStatus: $createStatus, updateStatus: $updateStatus, deleteStatus: $deleteStatus, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ProductCategoryStateCopyWith<$Res> implements $ProductCategoryStateCopyWith<$Res> {
  factory _$ProductCategoryStateCopyWith(_ProductCategoryState value, $Res Function(_ProductCategoryState) _then) = __$ProductCategoryStateCopyWithImpl;
@override @useResult
$Res call({
 ProductCategoryStatus createStatus, ProductCategoryStatus updateStatus, ProductCategoryStatus deleteStatus, String? message
});




}
/// @nodoc
class __$ProductCategoryStateCopyWithImpl<$Res>
    implements _$ProductCategoryStateCopyWith<$Res> {
  __$ProductCategoryStateCopyWithImpl(this._self, this._then);

  final _ProductCategoryState _self;
  final $Res Function(_ProductCategoryState) _then;

/// Create a copy of ProductCategoryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createStatus = null,Object? updateStatus = null,Object? deleteStatus = null,Object? message = freezed,}) {
  return _then(_ProductCategoryState(
createStatus: null == createStatus ? _self.createStatus : createStatus // ignore: cast_nullable_to_non_nullable
as ProductCategoryStatus,updateStatus: null == updateStatus ? _self.updateStatus : updateStatus // ignore: cast_nullable_to_non_nullable
as ProductCategoryStatus,deleteStatus: null == deleteStatus ? _self.deleteStatus : deleteStatus // ignore: cast_nullable_to_non_nullable
as ProductCategoryStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
