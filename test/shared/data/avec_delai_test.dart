import 'dart:async';

import 'package:borrowbetter/src/shared/data/avec_delai.dart';
import 'package:borrowbetter/src/shared/domain/failure.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('une opération rapide passe', () async {
    expect(await avecDelai(Future.value(3)), 3);
  });

  test('une opération bloquée devient une erreur réseau', () async {
    await expectLater(
      avecDelai(Completer<int>().future),
      throwsA(isA<PasDeReseau>()),
    );
  }, timeout: const Timeout(Duration(seconds: 20)));
}
