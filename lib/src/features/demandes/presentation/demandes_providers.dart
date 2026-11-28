import 'package:borrowbetter/src/features/auth/data/depot_auth.dart';
import 'package:borrowbetter/src/features/demandes/data/depot_demandes_firestore.dart';
import 'package:borrowbetter/src/features/demandes/domain/demande.dart';
import 'package:borrowbetter/src/features/demandes/domain/depot_demandes.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final depotDemandesProvider = Provider<DepotDemandes>(
  (ref) => DepotDemandesFirestore(FirebaseFirestore.instance),
);

final demandesEmpruntsProvider = StreamProvider<List<Demande>>((ref) {
  final compte = ref.watch(etatAuthProvider).value;
  if (compte == null) return const Stream<List<Demande>>.empty();
  return ref.watch(depotDemandesProvider).surveillerEmprunts(compte.uid);
});

final demandesRecuesProvider = StreamProvider<List<Demande>>((ref) {
  final compte = ref.watch(etatAuthProvider).value;
  if (compte == null) return const Stream<List<Demande>>.empty();
  return ref.watch(depotDemandesProvider).surveillerRecues(compte.uid);
});

/// Une demande absente n'apparaîtra pas en réessayant.
// ignore: specify_nonobvious_property_types
final demandeProvider = FutureProvider.autoDispose.family<Demande, String>((
  ref,
  id,
) async {
  final demande = await ref.watch(depotDemandesProvider).parId(id);
  if (demande == null) throw const Introuvable();
  return demande;
}, retry: (nombre, erreur) => null);
