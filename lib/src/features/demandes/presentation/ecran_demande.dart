import 'package:borrowbetter/src/features/auth/presentation/decoration_champ.dart';
import 'package:borrowbetter/src/features/demandes/presentation/creation_demande.dart';
import 'package:borrowbetter/src/features/objets/domain/objet.dart';
import 'package:borrowbetter/src/features/objets/presentation/objets_providers.dart';
import 'package:borrowbetter/src/shared/l10n/app_localizations.dart';
import 'package:borrowbetter/src/shared/presentation/message_pour.dart';
import 'package:borrowbetter/src/shared/theme/dimensions.dart';
import 'package:borrowbetter/src/shared/widgets/bouton_principal.dart';
import 'package:borrowbetter/src/shared/widgets/centre_chargement.dart';
import 'package:borrowbetter/src/shared/widgets/erreur_vue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class EcranDemande extends ConsumerWidget {
  const new({required this.objetId, super.key});

  final String objetId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textes = AppLocalizations.of(context);
    final objet = ref.watch(objetProvider(objetId));
    return Scaffold(
      appBar: AppBar(title: Text(textes.demandeTitre)),
      body: objet.when(
        loading: () => const CentreChargement(),
        error: (erreur, trace) => ErreurVue(
          message: messagePour(textes, erreur),
          libelleReessayer: textes.actionReessayer,
          onReessayer: () => ref.invalidate(objetProvider(objetId)),
        ),
        data: (objet) => SafeArea(child: _FormulaireDemande(objet: objet)),
      ),
    );
  }
}

class _FormulaireDemande extends ConsumerStatefulWidget {
  const new({required this.objet});

  final Objet objet;

  @override
  ConsumerState<_FormulaireDemande> createState() => _EtatFormulaireDemande();
}

class _EtatFormulaireDemande extends ConsumerState<_FormulaireDemande> {
  final _message = TextEditingController();
  DateTimeRange? _periode;
  var _periodeManquante = false;
  var _envoiDemarre = false;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  Future<void> _choisirPeriode() async {
    final aujourdhui = DateTime.now();
    final debutPossible = DateTime(
      aujourdhui.year,
      aujourdhui.month,
      aujourdhui.day,
    );
    final choix = await showDateRangePicker(
      context: context,
      firstDate: debutPossible,
      lastDate: debutPossible.add(const Duration(days: 365)),
      initialDateRange: _periode,
    );
    if (choix == null || !mounted) return;
    setState(() {
      _periode = choix;
      _periodeManquante = false;
    });
  }

  Future<void> _envoyer() async {
    final periode = _periode;
    if (periode == null) {
      setState(() => _periodeManquante = true);
      return;
    }
    FocusScope.of(context).unfocus();
    _envoiDemarre = true;
    await ref
        .read(creationDemandeProvider.notifier)
        .envoyer(objet: widget.objet, periode: periode, message: _message.text);
  }

  @override
  Widget build(BuildContext context) {
    final textes = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final langue = Localizations.localeOf(context).languageCode;
    final etat = ref.watch(creationDemandeProvider);
    final messager = ScaffoldMessenger.of(context);
    final routeur = GoRouter.of(context);

    ref.listen(creationDemandeProvider, (avant, apres) {
      if (!_envoiDemarre) return;
      if (apres is AsyncError) {
        _envoiDemarre = false;
        messager.showSnackBar(
          SnackBar(content: Text(messagePour(textes, apres.error))),
        );
      } else if ((avant?.isLoading ?? false) && apres is AsyncData) {
        _envoiDemarre = false;
        messager.showSnackBar(SnackBar(content: Text(textes.demandeEnvoyee)));
        routeur.pop();
      }
    });

    final periode = _periode;
    final format = DateFormat.yMMMd(langue);
    final nbJours = periode == null
        ? 0
        : periode.end.difference(periode.start).inDays + 1;

    return ListView(
      padding: const EdgeInsets.all(Espacements.l),
      children: [
        Text(
          widget.objet.titre,
          style: theme.textTheme.titleLarge?.copyWith(
            color: scheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: Espacements.l),
        Text(textes.demandePeriode, style: theme.textTheme.titleMedium),
        const SizedBox(height: Espacements.s),
        OutlinedButton.icon(
          onPressed: etat.isLoading ? null : _choisirPeriode,
          icon: const Icon(Icons.date_range_outlined),
          label: Text(
            periode == null
                ? textes.demandePeriodeChoisir
                : textes.demandePeriodeResume(
                    format.format(periode.start),
                    format.format(periode.end),
                  ),
          ),
        ),
        if (periode != null)
          Padding(
            padding: const EdgeInsets.only(top: Espacements.s),
            child: Text(
              textes.demandeNbJours(nbJours),
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        if (_periodeManquante)
          Padding(
            padding: const EdgeInsets.only(top: Espacements.s),
            child: Text(
              textes.demandePeriodeObligatoire,
              style: theme.textTheme.bodySmall?.copyWith(color: scheme.error),
            ),
          ),
        const SizedBox(height: Espacements.l),
        TextField(
          controller: _message,
          maxLines: 4,
          maxLength: 300,
          decoration:
              decorationChamp(
                libelle: textes.demandeMessage,
                icone: Icons.chat_bubble_outline,
              ).copyWith(
                prefixIcon: const SizedBox(
                  width: 48,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: EdgeInsets.only(top: Espacements.m),
                      child: Icon(Icons.chat_bubble_outline),
                    ),
                  ),
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 48,
                  minHeight: 48,
                  maxWidth: 48,
                ),
              ),
        ),
        const SizedBox(height: Espacements.l),
        BoutonPrincipal(
          libelle: textes.demandeEnvoyer,
          onPressed: etat.isLoading ? null : _envoyer,
          enChargement: etat.isLoading,
        ),
      ],
    );
  }
}
