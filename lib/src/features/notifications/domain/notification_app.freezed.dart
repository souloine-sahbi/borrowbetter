// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_app.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationApp {

 String get id; String get destinataireId; TypeNotification get type; String get demandeId; String get objetTitre; String get acteurNom; bool get lu; DateTime get creeLe;
/// Create a copy of NotificationApp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationAppCopyWith<NotificationApp> get copyWith => _$NotificationAppCopyWithImpl<NotificationApp>(this as NotificationApp, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationApp;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationApp&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.destinataireId, _this.destinataireId) || other.destinataireId == _this.destinataireId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.demandeId, _this.demandeId) || other.demandeId == _this.demandeId)&&(identical(other.objetTitre, _this.objetTitre) || other.objetTitre == _this.objetTitre)&&(identical(other.acteurNom, _this.acteurNom) || other.acteurNom == _this.acteurNom)&&(identical(other.lu, _this.lu) || other.lu == _this.lu)&&(identical(other.creeLe, _this.creeLe) || other.creeLe == _this.creeLe));
}


@override
int get hashCode {
  final _this = this as NotificationApp;
  return Object.hash(runtimeType,_this.id,_this.destinataireId,_this.type,_this.demandeId,_this.objetTitre,_this.acteurNom,_this.lu,_this.creeLe);
}

@override
String toString() {
  final _this = this as NotificationApp;
  return 'NotificationApp(id: ${_this.id}, destinataireId: ${_this.destinataireId}, type: ${_this.type}, demandeId: ${_this.demandeId}, objetTitre: ${_this.objetTitre}, acteurNom: ${_this.acteurNom}, lu: ${_this.lu}, creeLe: ${_this.creeLe})';
}


}

/// @nodoc
abstract mixin class $NotificationAppCopyWith<$Res>  {
  factory $NotificationAppCopyWith(NotificationApp value, $Res Function(NotificationApp) _then) = _$NotificationAppCopyWithImpl;
@useResult
$Res call({
 String id, String destinataireId, TypeNotification type, String demandeId, String objetTitre, String acteurNom, bool lu, DateTime creeLe
});




}
/// @nodoc
class _$NotificationAppCopyWithImpl<$Res>
    implements $NotificationAppCopyWith<$Res> {
  _$NotificationAppCopyWithImpl(this._self, this._then);

  final NotificationApp _self;
  final $Res Function(NotificationApp) _then;

/// Create a copy of NotificationApp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? destinataireId = null,Object? type = null,Object? demandeId = null,Object? objetTitre = null,Object? acteurNom = null,Object? lu = null,Object? creeLe = null,}) {
  return _then(NotificationApp(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,destinataireId: null == destinataireId ? _self.destinataireId : destinataireId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TypeNotification,demandeId: null == demandeId ? _self.demandeId : demandeId // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,acteurNom: null == acteurNom ? _self.acteurNom : acteurNom // ignore: cast_nullable_to_non_nullable
as String,lu: null == lu ? _self.lu : lu // ignore: cast_nullable_to_non_nullable
as bool,creeLe: null == creeLe ? _self.creeLe : creeLe // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationApp].
extension NotificationAppPatterns on NotificationApp {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationApp value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationApp() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationApp value)  $default,){
final _that = this;
switch (_that) {
case _NotificationApp():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationApp value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationApp() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String destinataireId,  TypeNotification type,  String demandeId,  String objetTitre,  String acteurNom,  bool lu,  DateTime creeLe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationApp() when $default != null:
return $default(_that.id,_that.destinataireId,_that.type,_that.demandeId,_that.objetTitre,_that.acteurNom,_that.lu,_that.creeLe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String destinataireId,  TypeNotification type,  String demandeId,  String objetTitre,  String acteurNom,  bool lu,  DateTime creeLe)  $default,) {final _that = this;
switch (_that) {
case _NotificationApp():
return $default(_that.id,_that.destinataireId,_that.type,_that.demandeId,_that.objetTitre,_that.acteurNom,_that.lu,_that.creeLe);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String destinataireId,  TypeNotification type,  String demandeId,  String objetTitre,  String acteurNom,  bool lu,  DateTime creeLe)?  $default,) {final _that = this;
switch (_that) {
case _NotificationApp() when $default != null:
return $default(_that.id,_that.destinataireId,_that.type,_that.demandeId,_that.objetTitre,_that.acteurNom,_that.lu,_that.creeLe);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationApp implements NotificationApp {
  const _NotificationApp({required this.id, required this.destinataireId, required this.type, required this.demandeId, required this.objetTitre, required this.acteurNom, required this.lu, required this.creeLe});
  

@override final  String id;
@override final  String destinataireId;
@override final  TypeNotification type;
@override final  String demandeId;
@override final  String objetTitre;
@override final  String acteurNom;
@override final  bool lu;
@override final  DateTime creeLe;

/// Create a copy of NotificationApp
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationAppCopyWith<_NotificationApp> get copyWith => __$NotificationAppCopyWithImpl<_NotificationApp>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationApp&&(identical(other.id, id) || other.id == id)&&(identical(other.destinataireId, destinataireId) || other.destinataireId == destinataireId)&&(identical(other.type, type) || other.type == type)&&(identical(other.demandeId, demandeId) || other.demandeId == demandeId)&&(identical(other.objetTitre, objetTitre) || other.objetTitre == objetTitre)&&(identical(other.acteurNom, acteurNom) || other.acteurNom == acteurNom)&&(identical(other.lu, lu) || other.lu == lu)&&(identical(other.creeLe, creeLe) || other.creeLe == creeLe));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,destinataireId,type,demandeId,objetTitre,acteurNom,lu,creeLe);
}

@override
String toString() {
    return 'NotificationApp(id: $id, destinataireId: $destinataireId, type: $type, demandeId: $demandeId, objetTitre: $objetTitre, acteurNom: $acteurNom, lu: $lu, creeLe: $creeLe)';
}


}

/// @nodoc
abstract mixin class _$NotificationAppCopyWith<$Res> implements $NotificationAppCopyWith<$Res> {
  factory _$NotificationAppCopyWith(_NotificationApp value, $Res Function(_NotificationApp) _then) = __$NotificationAppCopyWithImpl;
@override @useResult
$Res call({
 String id, String destinataireId, TypeNotification type, String demandeId, String objetTitre, String acteurNom, bool lu, DateTime creeLe
});




}
/// @nodoc
class __$NotificationAppCopyWithImpl<$Res>
    implements _$NotificationAppCopyWith<$Res> {
  __$NotificationAppCopyWithImpl(this._self, this._then);

  final _NotificationApp _self;
  final $Res Function(_NotificationApp) _then;

/// Create a copy of NotificationApp
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? destinataireId = null,Object? type = null,Object? demandeId = null,Object? objetTitre = null,Object? acteurNom = null,Object? lu = null,Object? creeLe = null,}) {
  return _then(_NotificationApp(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,destinataireId: null == destinataireId ? _self.destinataireId : destinataireId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TypeNotification,demandeId: null == demandeId ? _self.demandeId : demandeId // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,acteurNom: null == acteurNom ? _self.acteurNom : acteurNom // ignore: cast_nullable_to_non_nullable
as String,lu: null == lu ? _self.lu : lu // ignore: cast_nullable_to_non_nullable
as bool,creeLe: null == creeLe ? _self.creeLe : creeLe // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$BrouillonNotification {

 String get destinataireId; TypeNotification get type; String get demandeId; String get objetTitre; String get acteurNom;
/// Create a copy of BrouillonNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrouillonNotificationCopyWith<BrouillonNotification> get copyWith => _$BrouillonNotificationCopyWithImpl<BrouillonNotification>(this as BrouillonNotification, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BrouillonNotification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrouillonNotification&&(identical(other.destinataireId, _this.destinataireId) || other.destinataireId == _this.destinataireId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.demandeId, _this.demandeId) || other.demandeId == _this.demandeId)&&(identical(other.objetTitre, _this.objetTitre) || other.objetTitre == _this.objetTitre)&&(identical(other.acteurNom, _this.acteurNom) || other.acteurNom == _this.acteurNom));
}


@override
int get hashCode {
  final _this = this as BrouillonNotification;
  return Object.hash(runtimeType,_this.destinataireId,_this.type,_this.demandeId,_this.objetTitre,_this.acteurNom);
}

@override
String toString() {
  final _this = this as BrouillonNotification;
  return 'BrouillonNotification(destinataireId: ${_this.destinataireId}, type: ${_this.type}, demandeId: ${_this.demandeId}, objetTitre: ${_this.objetTitre}, acteurNom: ${_this.acteurNom})';
}


}

/// @nodoc
abstract mixin class $BrouillonNotificationCopyWith<$Res>  {
  factory $BrouillonNotificationCopyWith(BrouillonNotification value, $Res Function(BrouillonNotification) _then) = _$BrouillonNotificationCopyWithImpl;
@useResult
$Res call({
 String destinataireId, TypeNotification type, String demandeId, String objetTitre, String acteurNom
});




}
/// @nodoc
class _$BrouillonNotificationCopyWithImpl<$Res>
    implements $BrouillonNotificationCopyWith<$Res> {
  _$BrouillonNotificationCopyWithImpl(this._self, this._then);

  final BrouillonNotification _self;
  final $Res Function(BrouillonNotification) _then;

/// Create a copy of BrouillonNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? destinataireId = null,Object? type = null,Object? demandeId = null,Object? objetTitre = null,Object? acteurNom = null,}) {
  return _then(BrouillonNotification(
destinataireId: null == destinataireId ? _self.destinataireId : destinataireId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TypeNotification,demandeId: null == demandeId ? _self.demandeId : demandeId // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,acteurNom: null == acteurNom ? _self.acteurNom : acteurNom // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BrouillonNotification].
extension BrouillonNotificationPatterns on BrouillonNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrouillonNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrouillonNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrouillonNotification value)  $default,){
final _that = this;
switch (_that) {
case _BrouillonNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrouillonNotification value)?  $default,){
final _that = this;
switch (_that) {
case _BrouillonNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String destinataireId,  TypeNotification type,  String demandeId,  String objetTitre,  String acteurNom)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrouillonNotification() when $default != null:
return $default(_that.destinataireId,_that.type,_that.demandeId,_that.objetTitre,_that.acteurNom);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String destinataireId,  TypeNotification type,  String demandeId,  String objetTitre,  String acteurNom)  $default,) {final _that = this;
switch (_that) {
case _BrouillonNotification():
return $default(_that.destinataireId,_that.type,_that.demandeId,_that.objetTitre,_that.acteurNom);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String destinataireId,  TypeNotification type,  String demandeId,  String objetTitre,  String acteurNom)?  $default,) {final _that = this;
switch (_that) {
case _BrouillonNotification() when $default != null:
return $default(_that.destinataireId,_that.type,_that.demandeId,_that.objetTitre,_that.acteurNom);case _:
  return null;

}
}

}

/// @nodoc


class _BrouillonNotification implements BrouillonNotification {
  const _BrouillonNotification({required this.destinataireId, required this.type, required this.demandeId, required this.objetTitre, required this.acteurNom});
  

@override final  String destinataireId;
@override final  TypeNotification type;
@override final  String demandeId;
@override final  String objetTitre;
@override final  String acteurNom;

/// Create a copy of BrouillonNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrouillonNotificationCopyWith<_BrouillonNotification> get copyWith => __$BrouillonNotificationCopyWithImpl<_BrouillonNotification>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrouillonNotification&&(identical(other.destinataireId, destinataireId) || other.destinataireId == destinataireId)&&(identical(other.type, type) || other.type == type)&&(identical(other.demandeId, demandeId) || other.demandeId == demandeId)&&(identical(other.objetTitre, objetTitre) || other.objetTitre == objetTitre)&&(identical(other.acteurNom, acteurNom) || other.acteurNom == acteurNom));
}


@override
int get hashCode {
    return Object.hash(runtimeType,destinataireId,type,demandeId,objetTitre,acteurNom);
}

@override
String toString() {
    return 'BrouillonNotification(destinataireId: $destinataireId, type: $type, demandeId: $demandeId, objetTitre: $objetTitre, acteurNom: $acteurNom)';
}


}

/// @nodoc
abstract mixin class _$BrouillonNotificationCopyWith<$Res> implements $BrouillonNotificationCopyWith<$Res> {
  factory _$BrouillonNotificationCopyWith(_BrouillonNotification value, $Res Function(_BrouillonNotification) _then) = __$BrouillonNotificationCopyWithImpl;
@override @useResult
$Res call({
 String destinataireId, TypeNotification type, String demandeId, String objetTitre, String acteurNom
});




}
/// @nodoc
class __$BrouillonNotificationCopyWithImpl<$Res>
    implements _$BrouillonNotificationCopyWith<$Res> {
  __$BrouillonNotificationCopyWithImpl(this._self, this._then);

  final _BrouillonNotification _self;
  final $Res Function(_BrouillonNotification) _then;

/// Create a copy of BrouillonNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? destinataireId = null,Object? type = null,Object? demandeId = null,Object? objetTitre = null,Object? acteurNom = null,}) {
  return _then(_BrouillonNotification(
destinataireId: null == destinataireId ? _self.destinataireId : destinataireId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TypeNotification,demandeId: null == demandeId ? _self.demandeId : demandeId // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,acteurNom: null == acteurNom ? _self.acteurNom : acteurNom // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
