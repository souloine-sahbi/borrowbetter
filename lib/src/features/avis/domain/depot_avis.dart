import 'package:borrowbetter/src/features/avis/domain/avis.dart';

abstract interface class DepotAvis {
  Stream<List<Avis>> surveillerRecus(String uid);

  Future<Avis?> donne({required String demandeId, required String auteurId});

  Future<void> creer(BrouillonAvis brouillon, {required String auteurId});
}
