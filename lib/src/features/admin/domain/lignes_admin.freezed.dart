// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lignes_admin.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LigneUtilisateur {

 String get uid; String get nom; String get email; StatutCompte get statut; DateTime get creeLe; String? get photoUrl;
/// Create a copy of LigneUtilisateur
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LigneUtilisateurCopyWith<LigneUtilisateur> get copyWith => _$LigneUtilisateurCopyWithImpl<LigneUtilisateur>(this as LigneUtilisateur, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LigneUtilisateur;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LigneUtilisateur&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.nom, _this.nom) || other.nom == _this.nom)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.statut, _this.statut) || other.statut == _this.statut)&&(identical(other.creeLe, _this.creeLe) || other.creeLe == _this.creeLe)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl));
}


@override
int get hashCode {
  final _this = this as LigneUtilisateur;
  return Object.hash(runtimeType,_this.uid,_this.nom,_this.email,_this.statut,_this.creeLe,_this.photoUrl);
}

@override
String toString() {
  final _this = this as LigneUtilisateur;
  return 'LigneUtilisateur(uid: ${_this.uid}, nom: ${_this.nom}, email: ${_this.email}, statut: ${_this.statut}, creeLe: ${_this.creeLe}, photoUrl: ${_this.photoUrl})';
}


}

/// @nodoc
abstract mixin class $LigneUtilisateurCopyWith<$Res>  {
  factory $LigneUtilisateurCopyWith(LigneUtilisateur value, $Res Function(LigneUtilisateur) _then) = _$LigneUtilisateurCopyWithImpl;
@useResult
$Res call({
 String uid, String nom, String email, StatutCompte statut, DateTime creeLe, String? photoUrl
});




}
/// @nodoc
class _$LigneUtilisateurCopyWithImpl<$Res>
    implements $LigneUtilisateurCopyWith<$Res> {
  _$LigneUtilisateurCopyWithImpl(this._self, this._then);

  final LigneUtilisateur _self;
  final $Res Function(LigneUtilisateur) _then;

/// Create a copy of LigneUtilisateur
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uid = null,Object? nom = null,Object? email = null,Object? statut = null,Object? creeLe = null,Object? photoUrl = freezed,}) {
  return _then(LigneUtilisateur(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,nom: null == nom ? _self.nom : nom // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,statut: null == statut ? _self.statut : statut // ignore: cast_nullable_to_non_nullable
as StatutCompte,creeLe: null == creeLe ? _self.creeLe : creeLe // ignore: cast_nullable_to_non_nullable
as DateTime,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LigneUtilisateur].
extension LigneUtilisateurPatterns on LigneUtilisateur {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LigneUtilisateur value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LigneUtilisateur() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LigneUtilisateur value)  $default,){
final _that = this;
switch (_that) {
case _LigneUtilisateur():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LigneUtilisateur value)?  $default,){
final _that = this;
switch (_that) {
case _LigneUtilisateur() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uid,  String nom,  String email,  StatutCompte statut,  DateTime creeLe,  String? photoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LigneUtilisateur() when $default != null:
return $default(_that.uid,_that.nom,_that.email,_that.statut,_that.creeLe,_that.photoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uid,  String nom,  String email,  StatutCompte statut,  DateTime creeLe,  String? photoUrl)  $default,) {final _that = this;
switch (_that) {
case _LigneUtilisateur():
return $default(_that.uid,_that.nom,_that.email,_that.statut,_that.creeLe,_that.photoUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uid,  String nom,  String email,  StatutCompte statut,  DateTime creeLe,  String? photoUrl)?  $default,) {final _that = this;
switch (_that) {
case _LigneUtilisateur() when $default != null:
return $default(_that.uid,_that.nom,_that.email,_that.statut,_that.creeLe,_that.photoUrl);case _:
  return null;

}
}

}

/// @nodoc


class _LigneUtilisateur implements LigneUtilisateur {
  const _LigneUtilisateur({required this.uid, required this.nom, required this.email, required this.statut, required this.creeLe, this.photoUrl});
  

@override final  String uid;
@override final  String nom;
@override final  String email;
@override final  StatutCompte statut;
@override final  DateTime creeLe;
@override final  String? photoUrl;

/// Create a copy of LigneUtilisateur
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LigneUtilisateurCopyWith<_LigneUtilisateur> get copyWith => __$LigneUtilisateurCopyWithImpl<_LigneUtilisateur>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LigneUtilisateur&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.nom, nom) || other.nom == nom)&&(identical(other.email, email) || other.email == email)&&(identical(other.statut, statut) || other.statut == statut)&&(identical(other.creeLe, creeLe) || other.creeLe == creeLe)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,uid,nom,email,statut,creeLe,photoUrl);
}

@override
String toString() {
    return 'LigneUtilisateur(uid: $uid, nom: $nom, email: $email, statut: $statut, creeLe: $creeLe, photoUrl: $photoUrl)';
}


}

/// @nodoc
abstract mixin class _$LigneUtilisateurCopyWith<$Res> implements $LigneUtilisateurCopyWith<$Res> {
  factory _$LigneUtilisateurCopyWith(_LigneUtilisateur value, $Res Function(_LigneUtilisateur) _then) = __$LigneUtilisateurCopyWithImpl;
@override @useResult
$Res call({
 String uid, String nom, String email, StatutCompte statut, DateTime creeLe, String? photoUrl
});




}
/// @nodoc
class __$LigneUtilisateurCopyWithImpl<$Res>
    implements _$LigneUtilisateurCopyWith<$Res> {
  __$LigneUtilisateurCopyWithImpl(this._self, this._then);

  final _LigneUtilisateur _self;
  final $Res Function(_LigneUtilisateur) _then;

/// Create a copy of LigneUtilisateur
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uid = null,Object? nom = null,Object? email = null,Object? statut = null,Object? creeLe = null,Object? photoUrl = freezed,}) {
  return _then(_LigneUtilisateur(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,nom: null == nom ? _self.nom : nom // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,statut: null == statut ? _self.statut : statut // ignore: cast_nullable_to_non_nullable
as StatutCompte,creeLe: null == creeLe ? _self.creeLe : creeLe // ignore: cast_nullable_to_non_nullable
as DateTime,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$LigneObjet {

 String get id; String get titre; String get proprietaireNom; CategorieObjet get categorie; StatutObjet get statut; DateTime get creeLe; String? get imageUrl;
/// Create a copy of LigneObjet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LigneObjetCopyWith<LigneObjet> get copyWith => _$LigneObjetCopyWithImpl<LigneObjet>(this as LigneObjet, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LigneObjet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LigneObjet&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.titre, _this.titre) || other.titre == _this.titre)&&(identical(other.proprietaireNom, _this.proprietaireNom) || other.proprietaireNom == _this.proprietaireNom)&&(identical(other.categorie, _this.categorie) || other.categorie == _this.categorie)&&(identical(other.statut, _this.statut) || other.statut == _this.statut)&&(identical(other.creeLe, _this.creeLe) || other.creeLe == _this.creeLe)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl));
}


@override
int get hashCode {
  final _this = this as LigneObjet;
  return Object.hash(runtimeType,_this.id,_this.titre,_this.proprietaireNom,_this.categorie,_this.statut,_this.creeLe,_this.imageUrl);
}

@override
String toString() {
  final _this = this as LigneObjet;
  return 'LigneObjet(id: ${_this.id}, titre: ${_this.titre}, proprietaireNom: ${_this.proprietaireNom}, categorie: ${_this.categorie}, statut: ${_this.statut}, creeLe: ${_this.creeLe}, imageUrl: ${_this.imageUrl})';
}


}

/// @nodoc
abstract mixin class $LigneObjetCopyWith<$Res>  {
  factory $LigneObjetCopyWith(LigneObjet value, $Res Function(LigneObjet) _then) = _$LigneObjetCopyWithImpl;
@useResult
$Res call({
 String id, String titre, String proprietaireNom, CategorieObjet categorie, StatutObjet statut, DateTime creeLe, String? imageUrl
});




}
/// @nodoc
class _$LigneObjetCopyWithImpl<$Res>
    implements $LigneObjetCopyWith<$Res> {
  _$LigneObjetCopyWithImpl(this._self, this._then);

  final LigneObjet _self;
  final $Res Function(LigneObjet) _then;

/// Create a copy of LigneObjet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? titre = null,Object? proprietaireNom = null,Object? categorie = null,Object? statut = null,Object? creeLe = null,Object? imageUrl = freezed,}) {
  return _then(LigneObjet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titre: null == titre ? _self.titre : titre // ignore: cast_nullable_to_non_nullable
as String,proprietaireNom: null == proprietaireNom ? _self.proprietaireNom : proprietaireNom // ignore: cast_nullable_to_non_nullable
as String,categorie: null == categorie ? _self.categorie : categorie // ignore: cast_nullable_to_non_nullable
as CategorieObjet,statut: null == statut ? _self.statut : statut // ignore: cast_nullable_to_non_nullable
as StatutObjet,creeLe: null == creeLe ? _self.creeLe : creeLe // ignore: cast_nullable_to_non_nullable
as DateTime,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LigneObjet].
extension LigneObjetPatterns on LigneObjet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LigneObjet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LigneObjet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LigneObjet value)  $default,){
final _that = this;
switch (_that) {
case _LigneObjet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LigneObjet value)?  $default,){
final _that = this;
switch (_that) {
case _LigneObjet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String titre,  String proprietaireNom,  CategorieObjet categorie,  StatutObjet statut,  DateTime creeLe,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LigneObjet() when $default != null:
return $default(_that.id,_that.titre,_that.proprietaireNom,_that.categorie,_that.statut,_that.creeLe,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String titre,  String proprietaireNom,  CategorieObjet categorie,  StatutObjet statut,  DateTime creeLe,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _LigneObjet():
return $default(_that.id,_that.titre,_that.proprietaireNom,_that.categorie,_that.statut,_that.creeLe,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String titre,  String proprietaireNom,  CategorieObjet categorie,  StatutObjet statut,  DateTime creeLe,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _LigneObjet() when $default != null:
return $default(_that.id,_that.titre,_that.proprietaireNom,_that.categorie,_that.statut,_that.creeLe,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc


class _LigneObjet implements LigneObjet {
  const _LigneObjet({required this.id, required this.titre, required this.proprietaireNom, required this.categorie, required this.statut, required this.creeLe, this.imageUrl});
  

@override final  String id;
@override final  String titre;
@override final  String proprietaireNom;
@override final  CategorieObjet categorie;
@override final  StatutObjet statut;
@override final  DateTime creeLe;
@override final  String? imageUrl;

/// Create a copy of LigneObjet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LigneObjetCopyWith<_LigneObjet> get copyWith => __$LigneObjetCopyWithImpl<_LigneObjet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LigneObjet&&(identical(other.id, id) || other.id == id)&&(identical(other.titre, titre) || other.titre == titre)&&(identical(other.proprietaireNom, proprietaireNom) || other.proprietaireNom == proprietaireNom)&&(identical(other.categorie, categorie) || other.categorie == categorie)&&(identical(other.statut, statut) || other.statut == statut)&&(identical(other.creeLe, creeLe) || other.creeLe == creeLe)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,titre,proprietaireNom,categorie,statut,creeLe,imageUrl);
}

@override
String toString() {
    return 'LigneObjet(id: $id, titre: $titre, proprietaireNom: $proprietaireNom, categorie: $categorie, statut: $statut, creeLe: $creeLe, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$LigneObjetCopyWith<$Res> implements $LigneObjetCopyWith<$Res> {
  factory _$LigneObjetCopyWith(_LigneObjet value, $Res Function(_LigneObjet) _then) = __$LigneObjetCopyWithImpl;
@override @useResult
$Res call({
 String id, String titre, String proprietaireNom, CategorieObjet categorie, StatutObjet statut, DateTime creeLe, String? imageUrl
});




}
/// @nodoc
class __$LigneObjetCopyWithImpl<$Res>
    implements _$LigneObjetCopyWith<$Res> {
  __$LigneObjetCopyWithImpl(this._self, this._then);

  final _LigneObjet _self;
  final $Res Function(_LigneObjet) _then;

/// Create a copy of LigneObjet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? titre = null,Object? proprietaireNom = null,Object? categorie = null,Object? statut = null,Object? creeLe = null,Object? imageUrl = freezed,}) {
  return _then(_LigneObjet(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titre: null == titre ? _self.titre : titre // ignore: cast_nullable_to_non_nullable
as String,proprietaireNom: null == proprietaireNom ? _self.proprietaireNom : proprietaireNom // ignore: cast_nullable_to_non_nullable
as String,categorie: null == categorie ? _self.categorie : categorie // ignore: cast_nullable_to_non_nullable
as CategorieObjet,statut: null == statut ? _self.statut : statut // ignore: cast_nullable_to_non_nullable
as StatutObjet,creeLe: null == creeLe ? _self.creeLe : creeLe // ignore: cast_nullable_to_non_nullable
as DateTime,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$LigneDemande {

 String get id; String get objetTitre; String get emprunteurNom; StatutDemande get statut; DateTime get dateDebut; DateTime get dateRetourPrevue;
/// Create a copy of LigneDemande
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LigneDemandeCopyWith<LigneDemande> get copyWith => _$LigneDemandeCopyWithImpl<LigneDemande>(this as LigneDemande, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LigneDemande;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LigneDemande&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.objetTitre, _this.objetTitre) || other.objetTitre == _this.objetTitre)&&(identical(other.emprunteurNom, _this.emprunteurNom) || other.emprunteurNom == _this.emprunteurNom)&&(identical(other.statut, _this.statut) || other.statut == _this.statut)&&(identical(other.dateDebut, _this.dateDebut) || other.dateDebut == _this.dateDebut)&&(identical(other.dateRetourPrevue, _this.dateRetourPrevue) || other.dateRetourPrevue == _this.dateRetourPrevue));
}


@override
int get hashCode {
  final _this = this as LigneDemande;
  return Object.hash(runtimeType,_this.id,_this.objetTitre,_this.emprunteurNom,_this.statut,_this.dateDebut,_this.dateRetourPrevue);
}

@override
String toString() {
  final _this = this as LigneDemande;
  return 'LigneDemande(id: ${_this.id}, objetTitre: ${_this.objetTitre}, emprunteurNom: ${_this.emprunteurNom}, statut: ${_this.statut}, dateDebut: ${_this.dateDebut}, dateRetourPrevue: ${_this.dateRetourPrevue})';
}


}

/// @nodoc
abstract mixin class $LigneDemandeCopyWith<$Res>  {
  factory $LigneDemandeCopyWith(LigneDemande value, $Res Function(LigneDemande) _then) = _$LigneDemandeCopyWithImpl;
@useResult
$Res call({
 String id, String objetTitre, String emprunteurNom, StatutDemande statut, DateTime dateDebut, DateTime dateRetourPrevue
});




}
/// @nodoc
class _$LigneDemandeCopyWithImpl<$Res>
    implements $LigneDemandeCopyWith<$Res> {
  _$LigneDemandeCopyWithImpl(this._self, this._then);

  final LigneDemande _self;
  final $Res Function(LigneDemande) _then;

/// Create a copy of LigneDemande
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? objetTitre = null,Object? emprunteurNom = null,Object? statut = null,Object? dateDebut = null,Object? dateRetourPrevue = null,}) {
  return _then(LigneDemande(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,emprunteurNom: null == emprunteurNom ? _self.emprunteurNom : emprunteurNom // ignore: cast_nullable_to_non_nullable
as String,statut: null == statut ? _self.statut : statut // ignore: cast_nullable_to_non_nullable
as StatutDemande,dateDebut: null == dateDebut ? _self.dateDebut : dateDebut // ignore: cast_nullable_to_non_nullable
as DateTime,dateRetourPrevue: null == dateRetourPrevue ? _self.dateRetourPrevue : dateRetourPrevue // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [LigneDemande].
extension LigneDemandePatterns on LigneDemande {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LigneDemande value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LigneDemande() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LigneDemande value)  $default,){
final _that = this;
switch (_that) {
case _LigneDemande():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LigneDemande value)?  $default,){
final _that = this;
switch (_that) {
case _LigneDemande() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String objetTitre,  String emprunteurNom,  StatutDemande statut,  DateTime dateDebut,  DateTime dateRetourPrevue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LigneDemande() when $default != null:
return $default(_that.id,_that.objetTitre,_that.emprunteurNom,_that.statut,_that.dateDebut,_that.dateRetourPrevue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String objetTitre,  String emprunteurNom,  StatutDemande statut,  DateTime dateDebut,  DateTime dateRetourPrevue)  $default,) {final _that = this;
switch (_that) {
case _LigneDemande():
return $default(_that.id,_that.objetTitre,_that.emprunteurNom,_that.statut,_that.dateDebut,_that.dateRetourPrevue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String objetTitre,  String emprunteurNom,  StatutDemande statut,  DateTime dateDebut,  DateTime dateRetourPrevue)?  $default,) {final _that = this;
switch (_that) {
case _LigneDemande() when $default != null:
return $default(_that.id,_that.objetTitre,_that.emprunteurNom,_that.statut,_that.dateDebut,_that.dateRetourPrevue);case _:
  return null;

}
}

}

/// @nodoc


class _LigneDemande implements LigneDemande {
  const _LigneDemande({required this.id, required this.objetTitre, required this.emprunteurNom, required this.statut, required this.dateDebut, required this.dateRetourPrevue});
  

@override final  String id;
@override final  String objetTitre;
@override final  String emprunteurNom;
@override final  StatutDemande statut;
@override final  DateTime dateDebut;
@override final  DateTime dateRetourPrevue;

/// Create a copy of LigneDemande
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LigneDemandeCopyWith<_LigneDemande> get copyWith => __$LigneDemandeCopyWithImpl<_LigneDemande>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LigneDemande&&(identical(other.id, id) || other.id == id)&&(identical(other.objetTitre, objetTitre) || other.objetTitre == objetTitre)&&(identical(other.emprunteurNom, emprunteurNom) || other.emprunteurNom == emprunteurNom)&&(identical(other.statut, statut) || other.statut == statut)&&(identical(other.dateDebut, dateDebut) || other.dateDebut == dateDebut)&&(identical(other.dateRetourPrevue, dateRetourPrevue) || other.dateRetourPrevue == dateRetourPrevue));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,objetTitre,emprunteurNom,statut,dateDebut,dateRetourPrevue);
}

@override
String toString() {
    return 'LigneDemande(id: $id, objetTitre: $objetTitre, emprunteurNom: $emprunteurNom, statut: $statut, dateDebut: $dateDebut, dateRetourPrevue: $dateRetourPrevue)';
}


}

/// @nodoc
abstract mixin class _$LigneDemandeCopyWith<$Res> implements $LigneDemandeCopyWith<$Res> {
  factory _$LigneDemandeCopyWith(_LigneDemande value, $Res Function(_LigneDemande) _then) = __$LigneDemandeCopyWithImpl;
@override @useResult
$Res call({
 String id, String objetTitre, String emprunteurNom, StatutDemande statut, DateTime dateDebut, DateTime dateRetourPrevue
});




}
/// @nodoc
class __$LigneDemandeCopyWithImpl<$Res>
    implements _$LigneDemandeCopyWith<$Res> {
  __$LigneDemandeCopyWithImpl(this._self, this._then);

  final _LigneDemande _self;
  final $Res Function(_LigneDemande) _then;

/// Create a copy of LigneDemande
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? objetTitre = null,Object? emprunteurNom = null,Object? statut = null,Object? dateDebut = null,Object? dateRetourPrevue = null,}) {
  return _then(_LigneDemande(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,objetTitre: null == objetTitre ? _self.objetTitre : objetTitre // ignore: cast_nullable_to_non_nullable
as String,emprunteurNom: null == emprunteurNom ? _self.emprunteurNom : emprunteurNom // ignore: cast_nullable_to_non_nullable
as String,statut: null == statut ? _self.statut : statut // ignore: cast_nullable_to_non_nullable
as StatutDemande,dateDebut: null == dateDebut ? _self.dateDebut : dateDebut // ignore: cast_nullable_to_non_nullable
as DateTime,dateRetourPrevue: null == dateRetourPrevue ? _self.dateRetourPrevue : dateRetourPrevue // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$LigneSignalement {

 String get id; CibleSignalement get cible; String get cibleId; MotifSignalement get motif; String get description; StatutSignalement get statut; DateTime get creeLe;
/// Create a copy of LigneSignalement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LigneSignalementCopyWith<LigneSignalement> get copyWith => _$LigneSignalementCopyWithImpl<LigneSignalement>(this as LigneSignalement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LigneSignalement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LigneSignalement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.cible, _this.cible) || other.cible == _this.cible)&&(identical(other.cibleId, _this.cibleId) || other.cibleId == _this.cibleId)&&(identical(other.motif, _this.motif) || other.motif == _this.motif)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.statut, _this.statut) || other.statut == _this.statut)&&(identical(other.creeLe, _this.creeLe) || other.creeLe == _this.creeLe));
}


@override
int get hashCode {
  final _this = this as LigneSignalement;
  return Object.hash(runtimeType,_this.id,_this.cible,_this.cibleId,_this.motif,_this.description,_this.statut,_this.creeLe);
}

@override
String toString() {
  final _this = this as LigneSignalement;
  return 'LigneSignalement(id: ${_this.id}, cible: ${_this.cible}, cibleId: ${_this.cibleId}, motif: ${_this.motif}, description: ${_this.description}, statut: ${_this.statut}, creeLe: ${_this.creeLe})';
}


}

/// @nodoc
abstract mixin class $LigneSignalementCopyWith<$Res>  {
  factory $LigneSignalementCopyWith(LigneSignalement value, $Res Function(LigneSignalement) _then) = _$LigneSignalementCopyWithImpl;
@useResult
$Res call({
 String id, CibleSignalement cible, String cibleId, MotifSignalement motif, String description, StatutSignalement statut, DateTime creeLe
});




}
/// @nodoc
class _$LigneSignalementCopyWithImpl<$Res>
    implements $LigneSignalementCopyWith<$Res> {
  _$LigneSignalementCopyWithImpl(this._self, this._then);

  final LigneSignalement _self;
  final $Res Function(LigneSignalement) _then;

/// Create a copy of LigneSignalement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? cible = null,Object? cibleId = null,Object? motif = null,Object? description = null,Object? statut = null,Object? creeLe = null,}) {
  return _then(LigneSignalement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,cible: null == cible ? _self.cible : cible // ignore: cast_nullable_to_non_nullable
as CibleSignalement,cibleId: null == cibleId ? _self.cibleId : cibleId // ignore: cast_nullable_to_non_nullable
as String,motif: null == motif ? _self.motif : motif // ignore: cast_nullable_to_non_nullable
as MotifSignalement,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,statut: null == statut ? _self.statut : statut // ignore: cast_nullable_to_non_nullable
as StatutSignalement,creeLe: null == creeLe ? _self.creeLe : creeLe // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [LigneSignalement].
extension LigneSignalementPatterns on LigneSignalement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LigneSignalement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LigneSignalement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LigneSignalement value)  $default,){
final _that = this;
switch (_that) {
case _LigneSignalement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LigneSignalement value)?  $default,){
final _that = this;
switch (_that) {
case _LigneSignalement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  CibleSignalement cible,  String cibleId,  MotifSignalement motif,  String description,  StatutSignalement statut,  DateTime creeLe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LigneSignalement() when $default != null:
return $default(_that.id,_that.cible,_that.cibleId,_that.motif,_that.description,_that.statut,_that.creeLe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  CibleSignalement cible,  String cibleId,  MotifSignalement motif,  String description,  StatutSignalement statut,  DateTime creeLe)  $default,) {final _that = this;
switch (_that) {
case _LigneSignalement():
return $default(_that.id,_that.cible,_that.cibleId,_that.motif,_that.description,_that.statut,_that.creeLe);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  CibleSignalement cible,  String cibleId,  MotifSignalement motif,  String description,  StatutSignalement statut,  DateTime creeLe)?  $default,) {final _that = this;
switch (_that) {
case _LigneSignalement() when $default != null:
return $default(_that.id,_that.cible,_that.cibleId,_that.motif,_that.description,_that.statut,_that.creeLe);case _:
  return null;

}
}

}

/// @nodoc


class _LigneSignalement implements LigneSignalement {
  const _LigneSignalement({required this.id, required this.cible, required this.cibleId, required this.motif, required this.description, required this.statut, required this.creeLe});
  

@override final  String id;
@override final  CibleSignalement cible;
@override final  String cibleId;
@override final  MotifSignalement motif;
@override final  String description;
@override final  StatutSignalement statut;
@override final  DateTime creeLe;

/// Create a copy of LigneSignalement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LigneSignalementCopyWith<_LigneSignalement> get copyWith => __$LigneSignalementCopyWithImpl<_LigneSignalement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LigneSignalement&&(identical(other.id, id) || other.id == id)&&(identical(other.cible, cible) || other.cible == cible)&&(identical(other.cibleId, cibleId) || other.cibleId == cibleId)&&(identical(other.motif, motif) || other.motif == motif)&&(identical(other.description, description) || other.description == description)&&(identical(other.statut, statut) || other.statut == statut)&&(identical(other.creeLe, creeLe) || other.creeLe == creeLe));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,cible,cibleId,motif,description,statut,creeLe);
}

@override
String toString() {
    return 'LigneSignalement(id: $id, cible: $cible, cibleId: $cibleId, motif: $motif, description: $description, statut: $statut, creeLe: $creeLe)';
}


}

/// @nodoc
abstract mixin class _$LigneSignalementCopyWith<$Res> implements $LigneSignalementCopyWith<$Res> {
  factory _$LigneSignalementCopyWith(_LigneSignalement value, $Res Function(_LigneSignalement) _then) = __$LigneSignalementCopyWithImpl;
@override @useResult
$Res call({
 String id, CibleSignalement cible, String cibleId, MotifSignalement motif, String description, StatutSignalement statut, DateTime creeLe
});




}
/// @nodoc
class __$LigneSignalementCopyWithImpl<$Res>
    implements _$LigneSignalementCopyWith<$Res> {
  __$LigneSignalementCopyWithImpl(this._self, this._then);

  final _LigneSignalement _self;
  final $Res Function(_LigneSignalement) _then;

/// Create a copy of LigneSignalement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? cible = null,Object? cibleId = null,Object? motif = null,Object? description = null,Object? statut = null,Object? creeLe = null,}) {
  return _then(_LigneSignalement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,cible: null == cible ? _self.cible : cible // ignore: cast_nullable_to_non_nullable
as CibleSignalement,cibleId: null == cibleId ? _self.cibleId : cibleId // ignore: cast_nullable_to_non_nullable
as String,motif: null == motif ? _self.motif : motif // ignore: cast_nullable_to_non_nullable
as MotifSignalement,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,statut: null == statut ? _self.statut : statut // ignore: cast_nullable_to_non_nullable
as StatutSignalement,creeLe: null == creeLe ? _self.creeLe : creeLe // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
