// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'avis.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Avis {

 String get id; String get demandeId; String get auteurId; String get auteurNom; String get destinataireId; String get objetTitre; int get note; DateTime get creeLe; String get commentaire;
/// Create a copy of Avis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvisCopyWith<Avis> get copyWith => _$AvisCopyWithImpl<Avis>(this as Avis, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Avis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Avis&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.demandeId, _this.demandeId) || other.demandeId == _this.demandeId)&&(identical(other.auteurId, _this.auteurId) || other.auteurId == _this.auteurId)&&(identical(other.auteurNom, _this.auteurNom) || other.auteurNom == _this.auteurNom)&&(identical(other.destinataireId, _this.destinataireId) || other.destinataireId == _this.destinataireId)&&(identical(other.objetTitre, _this.objetTitre) || other.objetTitre == _this.objetTitre)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.creeLe, _this.creeLe) || other.creeLe == _this.creeLe)&&(identical(other.commentaire, _this.commentaire) || other.commentaire == _this.commentaire));
}


@override
int get hashCode {
  final _this = this as Avis;
  return Object.hash(runtimeType,_this.id,_this.demandeId,_this.auteurId,_this.auteurNom,_this.destinataireId,_this.objetTitre,_this.note,_this.creeLe,_this.commentaire);
}

@override
String toString() {
  final _this = this as Avis;
  return 'Avis(id: ${_this.id}, demandeId: ${_this.demandeId}, auteurId: ${_this.auteurId}, auteurNom: ${_this.auteurNom}, destinataireId: ${_this.destinataireId}, objetTitre: ${_this.objetTitre}, note: ${_this.note}, creeLe: ${_this.creeLe}, commentaire: ${_this.commentaire})';
}


}

/// @nodoc
abstract mixin class $AvisCopyWith<$Res>  {
  factory $AvisCopyWith(Avis value, $Res Function(Avis) _then) = _$AvisCopyWithImpl;
@useResult
$Res call({
 String id, String demandeId, String auteurId, String auteurNom, String destinataireId, String objetTitre, int note, DateTime creeLe, String commentaire
});




}
/// @nodoc
class _$AvisCopyWithImpl<$Res>
    implements $AvisCopyWith<$Res> {
  _$AvisCopyWithImpl(this._self, this._then);

  final Avis _self;
  final $Res Function(Avis) _then;

/// Create a copy of Avis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? demandeId = null,Object? auteurId = null,Object? auteurNom = null,Object? destinataireId = null,Object? objetTitre = null,Object? note = null,Object? creeLe = null,Object? commentaire = null,}) {
  return _then(Avis(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,demandeId: null == demandeId ? _self.demandeId : demandeId // ignore: cast_nullable_to_non_nullable
as String,auteurId: null == auteurId ? _self.auteurId : auteurId // ignore: cast_nullable_to_non_nullable
as String,auteurNom: null == auteurNom ? _self.auteurNom : auteurNom // ignore: cast_nullable_to_non_nullable
as String,destinataireId: null == destinataireId ? _self.destinataireId : destinataireId // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as int,creeLe: null == creeLe ? _self.creeLe : creeLe // ignore: cast_nullable_to_non_nullable
as DateTime,commentaire: null == commentaire ? _self.commentaire : commentaire // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Avis].
extension AvisPatterns on Avis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Avis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Avis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Avis value)  $default,){
final _that = this;
switch (_that) {
case _Avis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Avis value)?  $default,){
final _that = this;
switch (_that) {
case _Avis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String demandeId,  String auteurId,  String auteurNom,  String destinataireId,  String objetTitre,  int note,  DateTime creeLe,  String commentaire)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Avis() when $default != null:
return $default(_that.id,_that.demandeId,_that.auteurId,_that.auteurNom,_that.destinataireId,_that.objetTitre,_that.note,_that.creeLe,_that.commentaire);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String demandeId,  String auteurId,  String auteurNom,  String destinataireId,  String objetTitre,  int note,  DateTime creeLe,  String commentaire)  $default,) {final _that = this;
switch (_that) {
case _Avis():
return $default(_that.id,_that.demandeId,_that.auteurId,_that.auteurNom,_that.destinataireId,_that.objetTitre,_that.note,_that.creeLe,_that.commentaire);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String demandeId,  String auteurId,  String auteurNom,  String destinataireId,  String objetTitre,  int note,  DateTime creeLe,  String commentaire)?  $default,) {final _that = this;
switch (_that) {
case _Avis() when $default != null:
return $default(_that.id,_that.demandeId,_that.auteurId,_that.auteurNom,_that.destinataireId,_that.objetTitre,_that.note,_that.creeLe,_that.commentaire);case _:
  return null;

}
}

}

/// @nodoc


class _Avis implements Avis {
  const _Avis({required this.id, required this.demandeId, required this.auteurId, required this.auteurNom, required this.destinataireId, required this.objetTitre, required this.note, required this.creeLe, this.commentaire = ''});
  

@override final  String id;
@override final  String demandeId;
@override final  String auteurId;
@override final  String auteurNom;
@override final  String destinataireId;
@override final  String objetTitre;
@override final  int note;
@override final  DateTime creeLe;
@override@JsonKey() final  String commentaire;

/// Create a copy of Avis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvisCopyWith<_Avis> get copyWith => __$AvisCopyWithImpl<_Avis>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Avis&&(identical(other.id, id) || other.id == id)&&(identical(other.demandeId, demandeId) || other.demandeId == demandeId)&&(identical(other.auteurId, auteurId) || other.auteurId == auteurId)&&(identical(other.auteurNom, auteurNom) || other.auteurNom == auteurNom)&&(identical(other.destinataireId, destinataireId) || other.destinataireId == destinataireId)&&(identical(other.objetTitre, objetTitre) || other.objetTitre == objetTitre)&&(identical(other.note, note) || other.note == note)&&(identical(other.creeLe, creeLe) || other.creeLe == creeLe)&&(identical(other.commentaire, commentaire) || other.commentaire == commentaire));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,demandeId,auteurId,auteurNom,destinataireId,objetTitre,note,creeLe,commentaire);
}

@override
String toString() {
    return 'Avis(id: $id, demandeId: $demandeId, auteurId: $auteurId, auteurNom: $auteurNom, destinataireId: $destinataireId, objetTitre: $objetTitre, note: $note, creeLe: $creeLe, commentaire: $commentaire)';
}


}

/// @nodoc
abstract mixin class _$AvisCopyWith<$Res> implements $AvisCopyWith<$Res> {
  factory _$AvisCopyWith(_Avis value, $Res Function(_Avis) _then) = __$AvisCopyWithImpl;
@override @useResult
$Res call({
 String id, String demandeId, String auteurId, String auteurNom, String destinataireId, String objetTitre, int note, DateTime creeLe, String commentaire
});




}
/// @nodoc
class __$AvisCopyWithImpl<$Res>
    implements _$AvisCopyWith<$Res> {
  __$AvisCopyWithImpl(this._self, this._then);

  final _Avis _self;
  final $Res Function(_Avis) _then;

/// Create a copy of Avis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? demandeId = null,Object? auteurId = null,Object? auteurNom = null,Object? destinataireId = null,Object? objetTitre = null,Object? note = null,Object? creeLe = null,Object? commentaire = null,}) {
  return _then(_Avis(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,demandeId: null == demandeId ? _self.demandeId : demandeId // ignore: cast_nullable_to_non_nullable
as String,auteurId: null == auteurId ? _self.auteurId : auteurId // ignore: cast_nullable_to_non_nullable
as String,auteurNom: null == auteurNom ? _self.auteurNom : auteurNom // ignore: cast_nullable_to_non_nullable
as String,destinataireId: null == destinataireId ? _self.destinataireId : destinataireId // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as int,creeLe: null == creeLe ? _self.creeLe : creeLe // ignore: cast_nullable_to_non_nullable
as DateTime,commentaire: null == commentaire ? _self.commentaire : commentaire // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$BrouillonAvis {

 String get demandeId; String get destinataireId; String get auteurNom; String get objetTitre; int get note; String get commentaire;
/// Create a copy of BrouillonAvis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrouillonAvisCopyWith<BrouillonAvis> get copyWith => _$BrouillonAvisCopyWithImpl<BrouillonAvis>(this as BrouillonAvis, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BrouillonAvis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrouillonAvis&&(identical(other.demandeId, _this.demandeId) || other.demandeId == _this.demandeId)&&(identical(other.destinataireId, _this.destinataireId) || other.destinataireId == _this.destinataireId)&&(identical(other.auteurNom, _this.auteurNom) || other.auteurNom == _this.auteurNom)&&(identical(other.objetTitre, _this.objetTitre) || other.objetTitre == _this.objetTitre)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.commentaire, _this.commentaire) || other.commentaire == _this.commentaire));
}


@override
int get hashCode {
  final _this = this as BrouillonAvis;
  return Object.hash(runtimeType,_this.demandeId,_this.destinataireId,_this.auteurNom,_this.objetTitre,_this.note,_this.commentaire);
}

@override
String toString() {
  final _this = this as BrouillonAvis;
  return 'BrouillonAvis(demandeId: ${_this.demandeId}, destinataireId: ${_this.destinataireId}, auteurNom: ${_this.auteurNom}, objetTitre: ${_this.objetTitre}, note: ${_this.note}, commentaire: ${_this.commentaire})';
}


}

/// @nodoc
abstract mixin class $BrouillonAvisCopyWith<$Res>  {
  factory $BrouillonAvisCopyWith(BrouillonAvis value, $Res Function(BrouillonAvis) _then) = _$BrouillonAvisCopyWithImpl;
@useResult
$Res call({
 String demandeId, String destinataireId, String auteurNom, String objetTitre, int note, String commentaire
});




}
/// @nodoc
class _$BrouillonAvisCopyWithImpl<$Res>
    implements $BrouillonAvisCopyWith<$Res> {
  _$BrouillonAvisCopyWithImpl(this._self, this._then);

  final BrouillonAvis _self;
  final $Res Function(BrouillonAvis) _then;

/// Create a copy of BrouillonAvis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? demandeId = null,Object? destinataireId = null,Object? auteurNom = null,Object? objetTitre = null,Object? note = null,Object? commentaire = null,}) {
  return _then(BrouillonAvis(
demandeId: null == demandeId ? _self.demandeId : demandeId // ignore: cast_nullable_to_non_nullable
as String,destinataireId: null == destinataireId ? _self.destinataireId : destinataireId // ignore: cast_nullable_to_non_nullable
as String,auteurNom: null == auteurNom ? _self.auteurNom : auteurNom // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as int,commentaire: null == commentaire ? _self.commentaire : commentaire // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BrouillonAvis].
extension BrouillonAvisPatterns on BrouillonAvis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrouillonAvis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrouillonAvis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrouillonAvis value)  $default,){
final _that = this;
switch (_that) {
case _BrouillonAvis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrouillonAvis value)?  $default,){
final _that = this;
switch (_that) {
case _BrouillonAvis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String demandeId,  String destinataireId,  String auteurNom,  String objetTitre,  int note,  String commentaire)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrouillonAvis() when $default != null:
return $default(_that.demandeId,_that.destinataireId,_that.auteurNom,_that.objetTitre,_that.note,_that.commentaire);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String demandeId,  String destinataireId,  String auteurNom,  String objetTitre,  int note,  String commentaire)  $default,) {final _that = this;
switch (_that) {
case _BrouillonAvis():
return $default(_that.demandeId,_that.destinataireId,_that.auteurNom,_that.objetTitre,_that.note,_that.commentaire);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String demandeId,  String destinataireId,  String auteurNom,  String objetTitre,  int note,  String commentaire)?  $default,) {final _that = this;
switch (_that) {
case _BrouillonAvis() when $default != null:
return $default(_that.demandeId,_that.destinataireId,_that.auteurNom,_that.objetTitre,_that.note,_that.commentaire);case _:
  return null;

}
}

}

/// @nodoc


class _BrouillonAvis implements BrouillonAvis {
  const _BrouillonAvis({required this.demandeId, required this.destinataireId, required this.auteurNom, required this.objetTitre, required this.note, this.commentaire = ''});
  

@override final  String demandeId;
@override final  String destinataireId;
@override final  String auteurNom;
@override final  String objetTitre;
@override final  int note;
@override@JsonKey() final  String commentaire;

/// Create a copy of BrouillonAvis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrouillonAvisCopyWith<_BrouillonAvis> get copyWith => __$BrouillonAvisCopyWithImpl<_BrouillonAvis>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrouillonAvis&&(identical(other.demandeId, demandeId) || other.demandeId == demandeId)&&(identical(other.destinataireId, destinataireId) || other.destinataireId == destinataireId)&&(identical(other.auteurNom, auteurNom) || other.auteurNom == auteurNom)&&(identical(other.objetTitre, objetTitre) || other.objetTitre == objetTitre)&&(identical(other.note, note) || other.note == note)&&(identical(other.commentaire, commentaire) || other.commentaire == commentaire));
}


@override
int get hashCode {
    return Object.hash(runtimeType,demandeId,destinataireId,auteurNom,objetTitre,note,commentaire);
}

@override
String toString() {
    return 'BrouillonAvis(demandeId: $demandeId, destinataireId: $destinataireId, auteurNom: $auteurNom, objetTitre: $objetTitre, note: $note, commentaire: $commentaire)';
}


}

/// @nodoc
abstract mixin class _$BrouillonAvisCopyWith<$Res> implements $BrouillonAvisCopyWith<$Res> {
  factory _$BrouillonAvisCopyWith(_BrouillonAvis value, $Res Function(_BrouillonAvis) _then) = __$BrouillonAvisCopyWithImpl;
@override @useResult
$Res call({
 String demandeId, String destinataireId, String auteurNom, String objetTitre, int note, String commentaire
});




}
/// @nodoc
class __$BrouillonAvisCopyWithImpl<$Res>
    implements _$BrouillonAvisCopyWith<$Res> {
  __$BrouillonAvisCopyWithImpl(this._self, this._then);

  final _BrouillonAvis _self;
  final $Res Function(_BrouillonAvis) _then;

/// Create a copy of BrouillonAvis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? demandeId = null,Object? destinataireId = null,Object? auteurNom = null,Object? objetTitre = null,Object? note = null,Object? commentaire = null,}) {
  return _then(_BrouillonAvis(
demandeId: null == demandeId ? _self.demandeId : demandeId // ignore: cast_nullable_to_non_nullable
as String,destinataireId: null == destinataireId ? _self.destinataireId : destinataireId // ignore: cast_nullable_to_non_nullable
as String,auteurNom: null == auteurNom ? _self.auteurNom : auteurNom // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as int,commentaire: null == commentaire ? _self.commentaire : commentaire // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
