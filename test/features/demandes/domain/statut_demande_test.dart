import 'package:borrowbetter/src/features/demandes/domain/statut_demande.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('le propriétaire accepte une demande en attente', () {
    expect(
      transitionAutorisee(
        de: StatutDemande.enAttente,
        vers: StatutDemande.acceptee,
        role: RoleDemande.proprietaire,
      ),
      isTrue,
    );
  });

  test("l'emprunteur ne peut pas accepter sa propre demande", () {
    expect(
      transitionAutorisee(
        de: StatutDemande.enAttente,
        vers: StatutDemande.acceptee,
        role: RoleDemande.emprunteur,
      ),
      isFalse,
    );
  });

  test('on ne revient jamais en arrière', () {
    expect(
      transitionAutorisee(
        de: StatutDemande.terminee,
        vers: StatutDemande.enAttente,
        role: RoleDemande.proprietaire,
      ),
      isFalse,
    );
  });

  test("l'emprunteur n'annule plus une demande acceptée", () {
    expect(
      transitionAutorisee(
        de: StatutDemande.acceptee,
        vers: StatutDemande.annulee,
        role: RoleDemande.emprunteur,
      ),
      isFalse,
    );
  });

  test('chaîne complète autorisée', () {
    const etapes = [
      (StatutDemande.enAttente, StatutDemande.acceptee),
      (StatutDemande.acceptee, StatutDemande.enCours),
      (StatutDemande.enCours, StatutDemande.terminee),
    ];
    for (final (de, vers) in etapes) {
      expect(
        transitionAutorisee(de: de, vers: vers, role: RoleDemande.proprietaire),
        isTrue,
        reason: '$de vers $vers',
      );
    }
  });

  test('seules acceptée et en cours bloquent les dates', () {
    expect(bloqueLesDates(StatutDemande.acceptee), isTrue);
    expect(bloqueLesDates(StatutDemande.enCours), isTrue);
    expect(bloqueLesDates(StatutDemande.enAttente), isFalse);
    expect(bloqueLesDates(StatutDemande.refusee), isFalse);
    expect(bloqueLesDates(StatutDemande.terminee), isFalse);
  });
}
