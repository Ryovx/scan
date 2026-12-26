// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Ryovx Scan';

  @override
  String get appTagline => 'Release Your Own Vision. eXcel.';

  @override
  String get scanHint => 'Pointez la caméra vers un code';

  @override
  String resultAnnounce(String text) {
    return '$text scanné';
  }

  @override
  String get batchOn => 'Mode lot';

  @override
  String get batchOff => 'Mode lot activé';

  @override
  String batchCount(int count) {
    return '$count scannés';
  }

  @override
  String get batchDuplicate => 'Déjà dans le lot';

  @override
  String get batchTitle => 'Lot';

  @override
  String get batchEmpty => 'Rien de scanné dans ce lot pour le moment.';

  @override
  String get batchCopyAll => 'Tout copier';

  @override
  String get batchShareAll => 'Tout partager';

  @override
  String get batchClear => 'Vider le lot';

  @override
  String get scanLowLight => 'Peu de lumière ? Allumez le flash.';

  @override
  String get scanLowLightAction => 'Allumer';

  @override
  String get scanTorchOn => 'Allumer le flash';

  @override
  String get scanTorchOff => 'Éteindre le flash';

  @override
  String get scanSwitchCamera => 'Changer de caméra';

  @override
  String get scanFromImage => 'Scanner depuis une image';

  @override
  String get scanImageNoCode => 'Aucun code trouvé dans cette image.';

  @override
  String get scanImageFailed => 'Cette image n\'a pas pu être ouverte.';

  @override
  String get cameraDeniedTitle => 'L\'accès à la caméra est désactivé';

  @override
  String get cameraDeniedBody =>
      'Ryovx Scan a besoin de la caméra pour lire les codes. Il n\'enregistre ni n\'envoie jamais ce qu\'il voit.';

  @override
  String get cameraDeniedAction => 'Ouvrir les réglages';

  @override
  String get cameraFailedTitle => 'La caméra n\'a pas démarré';

  @override
  String get cameraFailedBody =>
      'Fermez toute autre application qui utilise la caméra, puis réessayez.';

  @override
  String get retry => 'Réessayer';

  @override
  String get typeLink => 'Lien';

  @override
  String get typeWifi => 'Réseau Wi-Fi';

  @override
  String get typeContact => 'Contact';

  @override
  String get typeEmail => 'Adresse e-mail';

  @override
  String get typePhone => 'Numéro de téléphone';

  @override
  String get typeSms => 'Message texte';

  @override
  String get typeLocation => 'Lieu';

  @override
  String get typeProduct => 'Code produit';

  @override
  String get typeText => 'Texte';

  @override
  String get actionCopy => 'Copier';

  @override
  String get actionCopied => 'Copié';

  @override
  String get actionShare => 'Partager';

  @override
  String get actionShareCode => 'Partager le code en image';

  @override
  String get actionOpen => 'Ouvrir';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionCall => 'Appeler';

  @override
  String get actionSendMessage => 'Envoyer un message';

  @override
  String get actionSendEmail => 'Envoyer un e-mail';

  @override
  String get actionOpenMaps => 'Ouvrir dans la carte';

  @override
  String get actionOpenLink => 'Ouvrir le lien';

  @override
  String get linkConfirmTitle => 'Ouvrir ce lien ?';

  @override
  String get linkConfirmBody =>
      'Vous quittez Ryovx Scan pour ouvrir cette adresse dans votre navigateur.';

  @override
  String get linkInsecure =>
      'Cette adresse n\'est pas chiffrée. Ce qui y circule peut être lu en chemin.';

  @override
  String get wifiNetwork => 'Réseau';

  @override
  String get wifiPassword => 'Mot de passe';

  @override
  String get wifiSecurity => 'Sécurité';

  @override
  String get wifiHidden => 'Réseau masqué';

  @override
  String get wifiOpenNetwork => 'Ouvert, sans mot de passe';

  @override
  String get wifiShowPassword => 'Afficher le mot de passe';

  @override
  String get wifiHidePassword => 'Masquer le mot de passe';

  @override
  String get wifiOpenSettings => 'Ouvrir les réglages Wi-Fi';

  @override
  String get contactOrganization => 'Organisation';

  @override
  String get contactJobTitle => 'Fonction';

  @override
  String get contactPhone => 'Téléphone';

  @override
  String get contactEmail => 'E-mail';

  @override
  String get contactWebsite => 'Site web';

  @override
  String get contactNote => 'Note';

  @override
  String get contactShare => 'Partager le contact';

  @override
  String get productNumber => 'Numéro';

  @override
  String get productNoLookup =>
      'Ryovx Scan n\'a aucun accès au réseau, il ne cherche donc pas les produits.';

  @override
  String get textContent => 'Texte scanné';

  @override
  String get historyTitle => 'Historique';

  @override
  String get historyEmptyTitle => 'Aucun scan pour le moment';

  @override
  String get historyEmptyBody =>
      'Les codes que vous scannez sont enregistrés ici, sur ce téléphone uniquement.';

  @override
  String get historyClear => 'Effacer l\'historique';

  @override
  String get historyClearTitle => 'Supprimer tous les scans enregistrés ?';

  @override
  String get historyClearBody => 'Cette action est irréversible.';

  @override
  String get historyDeleted => 'Supprimé';

  @override
  String get historySearch => 'Rechercher';

  @override
  String get historySearchHint => 'Rechercher dans l\'historique';

  @override
  String get historyFilterAll => 'Tout';

  @override
  String get historyExport => 'Exporter';

  @override
  String get historyExportCsv => 'Exporter en CSV';

  @override
  String get historyExportJson => 'Exporter en JSON';

  @override
  String historySelected(int count) {
    return '$count sélectionnés';
  }

  @override
  String get historyDeleteSelected => 'Supprimer les scans sélectionnés';

  @override
  String get historyNoMatch => 'Rien ne correspond à cette recherche.';

  @override
  String get timeJustNow => 'À l\'instant';

  @override
  String timeToday(String time) {
    return 'Aujourd\'hui, $time';
  }

  @override
  String timeYesterday(String time) {
    return 'Hier, $time';
  }

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsScanning => 'Scan';

  @override
  String get settingsHaptics => 'Vibrer au scan';

  @override
  String get settingsAutoTorch => 'Proposer le flash en faible lumière';

  @override
  String get settingsHistory => 'Historique';

  @override
  String get settingsPrivacy => 'Confidentialité';

  @override
  String get settingsAppearance => 'Apparence';

  @override
  String get settingsAppearanceSystem => 'Système';

  @override
  String get settingsAppearanceLight => 'Clair';

  @override
  String get settingsAppearanceDark => 'Sombre';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Langue du système';

  @override
  String get settingsLegal => 'Mentions légales';

  @override
  String get privacyTitle => 'Confidentialité';

  @override
  String get eulaTitle => 'Contrat de licence utilisateur final';

  @override
  String get consentTitle => 'Avant de commencer';

  @override
  String get consentBody =>
      'Ryovx Scan lit les codes avec la caméra et garde tout sur ce téléphone. Lisez les conditions de la licence, puis acceptez-les pour continuer.';

  @override
  String get consentReadDone => 'Licence lue';

  @override
  String get consentAgree =>
      'J\'ai lu et j\'accepte le contrat de licence utilisateur final';

  @override
  String get consentContinue => 'Continuer';

  @override
  String get consentHint =>
      'Faites défiler jusqu\'à la fin de la licence pour continuer.';

  @override
  String get privacyIntro =>
      'Ryovx Scan lit les codes avec la caméra de votre téléphone. Ce qu\'il lit reste sur votre téléphone.';

  @override
  String get privacyPermission =>
      'Il demande une seule autorisation : la caméra. Aucune autre.';

  @override
  String get privacyNetwork =>
      'Il n\'a aucune autorisation réseau, il ne peut donc rien envoyer nulle part. Vous pouvez le vérifier vous-même dans les réglages Android, où l\'application n\'apparaît avec aucun accès réseau.';

  @override
  String get privacyCamera =>
      'Le flux de la caméra sert à trouver des codes et n\'est jamais enregistré ni conservé.';

  @override
  String get privacyData =>
      'Aucune publicité. Aucune analyse. Aucun compte. Aucun suivi.';

  @override
  String get privacyHistory =>
      'L\'historique des scans est stocké sur cet appareil et nulle part ailleurs. Vous pouvez le supprimer depuis les réglages.';

  @override
  String get aboutTitle => 'À propos';

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutLicence => 'Licence';

  @override
  String get aboutLicenceValue => 'GNU General Public License v3.0';

  @override
  String get aboutBody =>
      'Ryovx Scan est développé par Ryovx. Il fait une chose : lire des codes, vite et en privé.';

  @override
  String get formatQr => 'Code QR';

  @override
  String get formatCode => 'Code';

  @override
  String get actionFailed => 'Rien sur ce téléphone ne peut ouvrir cela.';

  @override
  String get linkAddress => 'Adresse';

  @override
  String get wifiCopyPassword => 'Copier le mot de passe';

  @override
  String get generateTitle => 'Créer un code';

  @override
  String get generateContent => 'Contenu';

  @override
  String get generateShare => 'Partager l\'image';

  @override
  String get generateInvalid =>
      'Ce contenu ne peut pas être encodé dans ce format.';

  @override
  String get generateNote =>
      'Le code est dessiné sur le téléphone. Rien n\'est envoyé nulle part, et l\'image part par le partage du système, donc uniquement là où vous l\'envoyez.';

  @override
  String get generateLatinOnly =>
      'Ce format ne porte que des caractères latins. Le QR porte toutes les langues.';

  @override
  String get createQr => 'Code QR';

  @override
  String get createBarcode => 'Code-barres';

  @override
  String get qrKind => 'Contenu';

  @override
  String get qrLink => 'Lien';

  @override
  String get qrText => 'Texte';

  @override
  String get qrWifi => 'Réseau Wi-Fi';

  @override
  String get qrWifiOpen => 'Ouvert';

  @override
  String get qrContact => 'Contact';

  @override
  String get qrEmail => 'E-mail';

  @override
  String get qrPhone => 'Numéro de téléphone';

  @override
  String get qrSms => 'Message texte';

  @override
  String get qrWhatsapp => 'Message WhatsApp';

  @override
  String get qrLocation => 'Lieu';

  @override
  String get qrEvent => 'Événement';

  @override
  String get qrOtp => 'Mot de passe à usage unique';

  @override
  String get qrCrypto => 'Adresse Bitcoin';

  @override
  String get qrStyle => 'Style';

  @override
  String get qrStylePlain => 'Noir sur blanc';

  @override
  String get qrStyleCustom => 'Personnalisé';

  @override
  String get qrStyleShape => 'Forme des modules';

  @override
  String get qrStyleSquare => 'Carrés';

  @override
  String get qrStyleRounded => 'Arrondis';

  @override
  String get qrStyleDots => 'Points';

  @override
  String get qrStyleDiamond => 'Losanges';

  @override
  String get qrStyleColour => 'Couleur';

  @override
  String get qrStyleGradient => 'Dégradé';

  @override
  String get qrStyleLogoChoose => 'Choisir un logo';

  @override
  String get qrStyleLogoChange => 'Changer le logo';

  @override
  String get qrStyleLogoRemove => 'Retirer le logo';

  @override
  String get qrStyleNote =>
      'Le noir sur blanc se lit sur tous les téléphones. Un logo ou un dégradé embellit le code et peut l\'empêcher d\'être lu en caisse : gardez-les pour les écrans et les impressions que vous maîtrisez.';

  @override
  String get fieldFirstName => 'Prénom';

  @override
  String get fieldLastName => 'Nom';

  @override
  String get fieldSubject => 'Objet';

  @override
  String get fieldMessage => 'Message';

  @override
  String get fieldLatitude => 'Latitude';

  @override
  String get fieldLongitude => 'Longitude';

  @override
  String get fieldLabel => 'Libellé';

  @override
  String get fieldTitle => 'Titre';

  @override
  String get fieldPlace => 'Lieu';

  @override
  String get fieldIssuer => 'Émetteur';

  @override
  String get fieldAccount => 'Compte';

  @override
  String get fieldSecret => 'Clé secrète';

  @override
  String get fieldAmount => 'Montant';

  @override
  String fieldDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String eulaVersion(String version) {
    return 'Version $version';
  }
}
