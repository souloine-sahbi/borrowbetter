// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'demande.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Demande {

 String get id; String get objetId; String get objetTitre; String get proprietaireId; String get emprunteurId; String get emprunteurNom; DateTime get dateDebut; DateTime get dateRetourPrevue; StatutDemande get statut; DateTime get createdAt; DateTime get updatedAt; String get message;/// Rempli par le propriétaire à l'acceptation.
 AdressePrivee? get adresseRemise;
/// Create a copy of Demande
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DemandeCopyWith<Demande> get copyWith => _$DemandeCopyWithImpl<Demande>(this as Demande, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Demande;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Demande&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.objetId, _this.objetId) || other.objetId == _this.objetId)&&(identical(other.objetTitre, _this.objetTitre) || other.objetTitre == _this.objetTitre)&&(identical(other.proprietaireId, _this.proprietaireId) || other.proprietaireId == _this.proprietaireId)&&(identical(other.emprunteurId, _this.emprunteurId) || other.emprunteurId == _this.emprunteurId)&&(identical(other.emprunteurNom, _this.emprunteurNom) || other.emprunteurNom == _this.emprunteurNom)&&(identical(other.dateDebut, _this.dateDebut) || other.dateDebut == _this.dateDebut)&&(identical(other.dateRetourPrevue, _this.dateRetourPrevue) || other.dateRetourPrevue == _this.dateRetourPrevue)&&(identical(other.statut, _this.statut) || other.statut == _this.statut)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.adresseRemise, _this.adresseRemise) || other.adresseRemise == _this.adresseRemise));
}


@override
int get hashCode {
  final _this = this as Demande;
  return Object.hash(runtimeType,_this.id,_this.objetId,_this.objetTitre,_this.proprietaireId,_this.emprunteurId,_this.emprunteurNom,_this.dateDebut,_this.dateRetourPrevue,_this.statut,_this.createdAt,_this.updatedAt,_this.message,_this.adresseRemise);
}

@override
String toString() {
  final _this = this as Demande;
  return 'Demande(id: ${_this.id}, objetId: ${_this.objetId}, objetTitre: ${_this.objetTitre}, proprietaireId: ${_this.proprietaireId}, emprunteurId: ${_this.emprunteurId}, emprunteurNom: ${_this.emprunteurNom}, dateDebut: ${_this.dateDebut}, dateRetourPrevue: ${_this.dateRetourPrevue}, statut: ${_this.statut}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, message: ${_this.message}, adresseRemise: ${_this.adresseRemise})';
}


}

/// @nodoc
abstract mixin class $DemandeCopyWith<$Res>  {
  factory $DemandeCopyWith(Demande value, $Res Function(Demande) _then) = _$DemandeCopyWithImpl;
@useResult
$Res call({
 String id, String objetId, String objetTitre, String proprietaireId, String emprunteurId, String emprunteurNom, DateTime dateDebut, DateTime dateRetourPrevue, StatutDemande statut, DateTime createdAt, DateTime updatedAt, String message, AdressePrivee? adresseRemise
});




}
/// @nodoc
class _$DemandeCopyWithImpl<$Res>
    implements $DemandeCopyWith<$Res> {
  _$DemandeCopyWithImpl(this._self, this._then);

  final Demande _self;
  final $Res Function(Demande) _then;

/// Create a copy of Demande
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? objetId = null,Object? objetTitre = null,Object? proprietaireId = null,Object? emprunteurId = null,Object? emprunteurNom = null,Object? dateDebut = null,Object? dateRetourPrevue = null,Object? statut = null,Object? createdAt = null,Object? updatedAt = null,Object? message = null,Object? adresseRemise = freezed,}) {
  return _then(Demande(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,objetId: null == objetId ? _self.objetId : objetId // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,proprietaireId: null == proprietaireId ? _self.proprietaireId : proprietaireId // ignore: cast_nullable_to_non_nullable
as String,emprunteurId: null == emprunteurId ? _self.emprunteurId : emprunteurId // ignore: cast_nullable_to_non_nullable
as String,emprunteurNom: null == emprunteurNom ? _self.emprunteurNom : emprunteurNom // ignore: cast_nullable_to_non_nullable
as String,dateDebut: null == dateDebut ? _self.dateDebut : dateDebut // ignore: cast_nullable_to_non_nullable
as DateTime,dateRetourPrevue: null == dateRetourPrevue ? _self.dateRetourPrevue : dateRetourPrevue // ignore: cast_nullable_to_non_nullable
as DateTime,statut: null == statut ? _self.statut : statut // ignore: cast_nullable_to_non_nullable
as StatutDemande,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,adresseRemise: freezed == adresseRemise ? _self.adresseRemise : adresseRemise // ignore: cast_nullable_to_non_nullable
as AdressePrivee?,
  ));
}

}


/// Adds pattern-matching-related methods to [Demande].
extension DemandePatterns on Demande {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Demande value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Demande() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Demande value)  $default,){
final _that = this;
switch (_that) {
case _Demande():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Demande value)?  $default,){
final _that = this;
switch (_that) {
case _Demande() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String objetId,  String objetTitre,  String proprietaireId,  String emprunteurId,  String emprunteurNom,  DateTime dateDebut,  DateTime dateRetourPrevue,  StatutDemande statut,  DateTime createdAt,  DateTime updatedAt,  String message,  AdressePrivee? adresseRemise)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Demande() when $default != null:
return $default(_that.id,_that.objetId,_that.objetTitre,_that.proprietaireId,_that.emprunteurId,_that.emprunteurNom,_that.dateDebut,_that.dateRetourPrevue,_that.statut,_that.createdAt,_that.updatedAt,_that.message,_that.adresseRemise);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String objetId,  String objetTitre,  String proprietaireId,  String emprunteurId,  String emprunteurNom,  DateTime dateDebut,  DateTime dateRetourPrevue,  StatutDemande statut,  DateTime createdAt,  DateTime updatedAt,  String message,  AdressePrivee? adresseRemise)  $default,) {final _that = this;
switch (_that) {
case _Demande():
return $default(_that.id,_that.objetId,_that.objetTitre,_that.proprietaireId,_that.emprunteurId,_that.emprunteurNom,_that.dateDebut,_that.dateRetourPrevue,_that.statut,_that.createdAt,_that.updatedAt,_that.message,_that.adresseRemise);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String objetId,  String objetTitre,  String proprietaireId,  String emprunteurId,  String emprunteurNom,  DateTime dateDebut,  DateTime dateRetourPrevue,  StatutDemande statut,  DateTime createdAt,  DateTime updatedAt,  String message,  AdressePrivee? adresseRemise)?  $default,) {final _that = this;
switch (_that) {
case _Demande() when $default != null:
return $default(_that.id,_that.objetId,_that.objetTitre,_that.proprietaireId,_that.emprunteurId,_that.emprunteurNom,_that.dateDebut,_that.dateRetourPrevue,_that.statut,_that.createdAt,_that.updatedAt,_that.message,_that.adresseRemise);case _:
  return null;

}
}

}

/// @nodoc


class _Demande implements Demande {
  const _Demande({required this.id, required this.objetId, required this.objetTitre, required this.proprietaireId, required this.emprunteurId, required this.emprunteurNom, required this.dateDebut, required this.dateRetourPrevue, required this.statut, required this.createdAt, required this.updatedAt, this.message = '', this.adresseRemise});
  

@override final  String id;
@override final  String objetId;
@override final  String objetTitre;
@override final  String proprietaireId;
@override final  String emprunteurId;
@override final  String emprunteurNom;
@override final  DateTime dateDebut;
@override final  DateTime dateRetourPrevue;
@override final  StatutDemande statut;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey() final  String message;
/// Rempli par le propriétaire à l'acceptation.
@override final  AdressePrivee? adresseRemise;

/// Create a copy of Demande
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DemandeCopyWith<_Demande> get copyWith => __$DemandeCopyWithImpl<_Demande>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Demande&&(identical(other.id, id) || other.id == id)&&(identical(other.objetId, objetId) || other.objetId == objetId)&&(identical(other.objetTitre, objetTitre) || other.objetTitre == objetTitre)&&(identical(other.proprietaireId, proprietaireId) || other.proprietaireId == proprietaireId)&&(identical(other.emprunteurId, emprunteurId) || other.emprunteurId == emprunteurId)&&(identical(other.emprunteurNom, emprunteurNom) || other.emprunteurNom == emprunteurNom)&&(identical(other.dateDebut, dateDebut) || other.dateDebut == dateDebut)&&(identical(other.dateRetourPrevue, dateRetourPrevue) || other.dateRetourPrevue == dateRetourPrevue)&&(identical(other.statut, statut) || other.statut == statut)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.message, message) || other.message == message)&&(identical(other.adresseRemise, adresseRemise) || other.adresseRemise == adresseRemise));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,objetId,objetTitre,proprietaireId,emprunteurId,emprunteurNom,dateDebut,dateRetourPrevue,statut,createdAt,updatedAt,message,adresseRemise);
}

@override
String toString() {
    return 'Demande(id: $id, objetId: $objetId, objetTitre: $objetTitre, proprietaireId: $proprietaireId, emprunteurId: $emprunteurId, emprunteurNom: $emprunteurNom, dateDebut: $dateDebut, dateRetourPrevue: $dateRetourPrevue, statut: $statut, createdAt: $createdAt, updatedAt: $updatedAt, message: $message, adresseRemise: $adresseRemise)';
}


}

/// @nodoc
abstract mixin class _$DemandeCopyWith<$Res> implements $DemandeCopyWith<$Res> {
  factory _$DemandeCopyWith(_Demande value, $Res Function(_Demande) _then) = __$DemandeCopyWithImpl;
@override @useResult
$Res call({
 String id, String objetId, String objetTitre, String proprietaireId, String emprunteurId, String emprunteurNom, DateTime dateDebut, DateTime dateRetourPrevue, StatutDemande statut, DateTime createdAt, DateTime updatedAt, String message, AdressePrivee? adresseRemise
});




}
/// @nodoc
class __$DemandeCopyWithImpl<$Res>
    implements _$DemandeCopyWith<$Res> {
  __$DemandeCopyWithImpl(this._self, this._then);

  final _Demande _self;
  final $Res Function(_Demande) _then;

/// Create a copy of Demande
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? objetId = null,Object? objetTitre = null,Object? proprietaireId = null,Object? emprunteurId = null,Object? emprunteurNom = null,Object? dateDebut = null,Object? dateRetourPrevue = null,Object? statut = null,Object? createdAt = null,Object? updatedAt = null,Object? message = null,Object? adresseRemise = freezed,}) {
  return _then(_Demande(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,objetId: null == objetId ? _self.objetId : objetId // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,proprietaireId: null == proprietaireId ? _self.proprietaireId : proprietaireId // ignore: cast_nullable_to_non_nullable
as String,emprunteurId: null == emprunteurId ? _self.emprunteurId : emprunteurId // ignore: cast_nullable_to_non_nullable
as String,emprunteurNom: null == emprunteurNom ? _self.emprunteurNom : emprunteurNom // ignore: cast_nullable_to_non_nullable
as String,dateDebut: null == dateDebut ? _self.dateDebut : dateDebut // ignore: cast_nullable_to_non_nullable
as DateTime,dateRetourPrevue: null == dateRetourPrevue ? _self.dateRetourPrevue : dateRetourPrevue // ignore: cast_nullable_to_non_nullable
as DateTime,statut: null == statut ? _self.statut : statut // ignore: cast_nullable_to_non_nullable
as StatutDemande,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,adresseRemise: freezed == adresseRemise ? _self.adresseRemise : adresseRemise // ignore: cast_nullable_to_non_nullable
as AdressePrivee?,
  ));
}


}

/// @nodoc
mixin _$BrouillonDemande {

 String get objetId; String get objetTitre; String get proprietaireId; String get emprunteurNom; DateTime get dateDebut; DateTime get dateRetourPrevue; String get message;
/// Create a copy of BrouillonDemande
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrouillonDemandeCopyWith<BrouillonDemande> get copyWith => _$BrouillonDemandeCopyWithImpl<BrouillonDemande>(this as BrouillonDemande, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BrouillonDemande;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrouillonDemande&&(identical(other.objetId, _this.objetId) || other.objetId == _this.objetId)&&(identical(other.objetTitre, _this.objetTitre) || other.objetTitre == _this.objetTitre)&&(identical(other.proprietaireId, _this.proprietaireId) || other.proprietaireId == _this.proprietaireId)&&(identical(other.emprunteurNom, _this.emprunteurNom) || other.emprunteurNom == _this.emprunteurNom)&&(identical(other.dateDebut, _this.dateDebut) || other.dateDebut == _this.dateDebut)&&(identical(other.dateRetourPrevue, _this.dateRetourPrevue) || other.dateRetourPrevue == _this.dateRetourPrevue)&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as BrouillonDemande;
  return Object.hash(runtimeType,_this.objetId,_this.objetTitre,_this.proprietaireId,_this.emprunteurNom,_this.dateDebut,_this.dateRetourPrevue,_this.message);
}

@override
String toString() {
  final _this = this as BrouillonDemande;
  return 'BrouillonDemande(objetId: ${_this.objetId}, objetTitre: ${_this.objetTitre}, proprietaireId: ${_this.proprietaireId}, emprunteurNom: ${_this.emprunteurNom}, dateDebut: ${_this.dateDebut}, dateRetourPrevue: ${_this.dateRetourPrevue}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $BrouillonDemandeCopyWith<$Res>  {
  factory $BrouillonDemandeCopyWith(BrouillonDemande value, $Res Function(BrouillonDemande) _then) = _$BrouillonDemandeCopyWithImpl;
@useResult
$Res call({
 String objetId, String objetTitre, String proprietaireId, String emprunteurNom, DateTime dateDebut, DateTime dateRetourPrevue, String message
});




}
/// @nodoc
class _$BrouillonDemandeCopyWithImpl<$Res>
    implements $BrouillonDemandeCopyWith<$Res> {
  _$BrouillonDemandeCopyWithImpl(this._self, this._then);

  final BrouillonDemande _self;
  final $Res Function(BrouillonDemande) _then;

/// Create a copy of BrouillonDemande
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? objetId = null,Object? objetTitre = null,Object? proprietaireId = null,Object? emprunteurNom = null,Object? dateDebut = null,Object? dateRetourPrevue = null,Object? message = null,}) {
  return _then(BrouillonDemande(
objetId: null == objetId ? _self.objetId : objetId // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,proprietaireId: null == proprietaireId ? _self.proprietaireId : proprietaireId // ignore: cast_nullable_to_non_nullable
as String,emprunteurNom: null == emprunteurNom ? _self.emprunteurNom : emprunteurNom // ignore: cast_nullable_to_non_nullable
as String,dateDebut: null == dateDebut ? _self.dateDebut : dateDebut // ignore: cast_nullable_to_non_nullable
as DateTime,dateRetourPrevue: null == dateRetourPrevue ? _self.dateRetourPrevue : dateRetourPrevue // ignore: cast_nullable_to_non_nullable
as DateTime,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BrouillonDemande].
extension BrouillonDemandePatterns on BrouillonDemande {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrouillonDemande value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrouillonDemande() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrouillonDemande value)  $default,){
final _that = this;
switch (_that) {
case _BrouillonDemande():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrouillonDemande value)?  $default,){
final _that = this;
switch (_that) {
case _BrouillonDemande() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String objetId,  String objetTitre,  String proprietaireId,  String emprunteurNom,  DateTime dateDebut,  DateTime dateRetourPrevue,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrouillonDemande() when $default != null:
return $default(_that.objetId,_that.objetTitre,_that.proprietaireId,_that.emprunteurNom,_that.dateDebut,_that.dateRetourPrevue,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String objetId,  String objetTitre,  String proprietaireId,  String emprunteurNom,  DateTime dateDebut,  DateTime dateRetourPrevue,  String message)  $default,) {final _that = this;
switch (_that) {
case _BrouillonDemande():
return $default(_that.objetId,_that.objetTitre,_that.proprietaireId,_that.emprunteurNom,_that.dateDebut,_that.dateRetourPrevue,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String objetId,  String objetTitre,  String proprietaireId,  String emprunteurNom,  DateTime dateDebut,  DateTime dateRetourPrevue,  String message)?  $default,) {final _that = this;
switch (_that) {
case _BrouillonDemande() when $default != null:
return $default(_that.objetId,_that.objetTitre,_that.proprietaireId,_that.emprunteurNom,_that.dateDebut,_that.dateRetourPrevue,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _BrouillonDemande implements BrouillonDemande {
  const _BrouillonDemande({required this.objetId, required this.objetTitre, required this.proprietaireId, required this.emprunteurNom, required this.dateDebut, required this.dateRetourPrevue, this.message = ''});
  

@override final  String objetId;
@override final  String objetTitre;
@override final  String proprietaireId;
@override final  String emprunteurNom;
@override final  DateTime dateDebut;
@override final  DateTime dateRetourPrevue;
@override@JsonKey() final  String message;

/// Create a copy of BrouillonDemande
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrouillonDemandeCopyWith<_BrouillonDemande> get copyWith => __$BrouillonDemandeCopyWithImpl<_BrouillonDemande>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrouillonDemande&&(identical(other.objetId, objetId) || other.objetId == objetId)&&(identical(other.objetTitre, objetTitre) || other.objetTitre == objetTitre)&&(identical(other.proprietaireId, proprietaireId) || other.proprietaireId == proprietaireId)&&(identical(other.emprunteurNom, emprunteurNom) || other.emprunteurNom == emprunteurNom)&&(identical(other.dateDebut, dateDebut) || other.dateDebut == dateDebut)&&(identical(other.dateRetourPrevue, dateRetourPrevue) || other.dateRetourPrevue == dateRetourPrevue)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,objetId,objetTitre,proprietaireId,emprunteurNom,dateDebut,dateRetourPrevue,message);
}

@override
String toString() {
    return 'BrouillonDemande(objetId: $objetId, objetTitre: $objetTitre, proprietaireId: $proprietaireId, emprunteurNom: $emprunteurNom, dateDebut: $dateDebut, dateRetourPrevue: $dateRetourPrevue, message: $message)';
}


}

/// @nodoc
abstract mixin class _$BrouillonDemandeCopyWith<$Res> implements $BrouillonDemandeCopyWith<$Res> {
  factory _$BrouillonDemandeCopyWith(_BrouillonDemande value, $Res Function(_BrouillonDemande) _then) = __$BrouillonDemandeCopyWithImpl;
@override @useResult
$Res call({
 String objetId, String objetTitre, String proprietaireId, String emprunteurNom, DateTime dateDebut, DateTime dateRetourPrevue, String message
});




}
/// @nodoc
class __$BrouillonDemandeCopyWithImpl<$Res>
    implements _$BrouillonDemandeCopyWith<$Res> {
  __$BrouillonDemandeCopyWithImpl(this._self, this._then);

  final _BrouillonDemande _self;
  final $Res Function(_BrouillonDemande) _then;

/// Create a copy of BrouillonDemande
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? objetId = null,Object? objetTitre = null,Object? proprietaireId = null,Object? emprunteurNom = null,Object? dateDebut = null,Object? dateRetourPrevue = null,Object? message = null,}) {
  return _then(_BrouillonDemande(
objetId: null == objetId ? _self.objetId : objetId // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,proprietaireId: null == proprietaireId ? _self.proprietaireId : proprietaireId // ignore: cast_nullable_to_non_nullable
as String,emprunteurNom: null == emprunteurNom ? _self.emprunteurNom : emprunteurNom // ignore: cast_nullable_to_non_nullable
as String,dateDebut: null == dateDebut ? _self.dateDebut : dateDebut // ignore: cast_nullable_to_non_nullable
as DateTime,dateRetourPrevue: null == dateRetourPrevue ? _self.dateRetourPrevue : dateRetourPrevue // ignore: cast_nullable_to_non_nullable
as DateTime,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
