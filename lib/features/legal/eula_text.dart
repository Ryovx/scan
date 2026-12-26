class EulaSection {
  const EulaSection(this.heading, this.body);

  final String heading;
  final String body;
}

const String eulaVersion = '1.0';

const Map<String, List<EulaSection>> _eulaSections = {
  'en': [
    EulaSection(
      '1. This agreement',
      'This End User Licence Agreement is between you and Ryovx for the app Ryovx Scan. Installing or using the app means you accept it. If you do not accept it, do not use the app.',
    ),
    EulaSection(
      '2. The licence you get',
      'Ryovx gives you a personal, non-exclusive, non-transferable licence to use Ryovx Scan on devices you own or control, free of charge. The app is published under the GNU General Public License v3.0, and that licence governs its source code.',
    ),
    EulaSection(
      '3. What the app does',
      'Ryovx Scan reads QR codes and barcodes with the camera and draws codes you ask it to create. It has no network permission, no account and no analytics. Everything it reads or creates stays on your device.',
    ),
    EulaSection(
      '4. Codes come from other people',
      'A code is written by whoever made it. Ryovx Scan shows you what a code contains, but it does not check that a link, a Wi-Fi network, a payment address or any other content is safe or true. Opening a link, joining a network or paying an address is your decision.',
    ),
    EulaSection(
      '5. Codes you create',
      'You are responsible for what you encode. Do not use the app to create codes that are unlawful or misleading, or that impersonate someone else.',
    ),
    EulaSection(
      '6. Your privacy',
      'The app collects nothing about you and sends nothing anywhere. Scan history is stored on this device and can be deleted from Settings at any time.',
    ),
    EulaSection(
      '7. No warranty',
      'Ryovx Scan is provided as it is, without warranty of any kind. Ryovx does not promise that every code will be read, that a code it creates will scan on every device, or that content read from a code is safe.',
    ),
    EulaSection(
      '8. Limits of liability',
      'To the extent the law allows, Ryovx is not liable for loss or damage arising from your use of the app or from content you scanned or created. Nothing here limits rights you have under the consumer law where you live.',
    ),
    EulaSection(
      '9. Changes to these terms',
      'These terms may change with a new release. When they do, the app shows the new version and asks you to accept it before you continue.',
    ),
    EulaSection(
      '10. Ending this licence',
      'You may end it at any time by uninstalling the app. It also ends if you break these terms.',
    ),
    EulaSection(
      '11. Law and contact',
      'These terms are governed by the laws of the Arab Republic of Egypt. Questions can be raised at github.com/Ryovx/scan/issues.',
    ),
  ],
  'ar': [
    EulaSection(
      '١. هذه الاتفاقية',
      'اتفاقية ترخيص المستخدم النهائي هذه بينك وبين Ryovx بشأن تطبيق Ryovx Scan. تثبيت التطبيق أو استخدامه يعني موافقتك عليها. وإن لم توافق فلا تستخدم التطبيق.',
    ),
    EulaSection(
      '٢. الترخيص الممنوح لك',
      'يمنحك Ryovx ترخيصًا شخصيًا غير حصري وغير قابل للتحويل لاستخدام Ryovx Scan على الأجهزة التي تملكها أو تتحكم بها، دون مقابل. والتطبيق منشور تحت رخصة جنو العمومية العامة الإصدار 3.0، وهذه الرخصة تحكم شفرته المصدرية.',
    ),
    EulaSection(
      '٣. ما يفعله التطبيق',
      'يقرأ Ryovx Scan رموز QR والباركود بالكاميرا، ويرسم الرموز التي تطلب إنشاءها. لا يملك إذن شبكة، ولا حسابًا، ولا أدوات تحليل. وكل ما يقرأه أو ينشئه يبقى على جهازك.',
    ),
    EulaSection(
      '٤. الرموز يأتي بها غيرك',
      'الرمز يكتبه من صنعه. يعرض عليك Ryovx Scan ما يحتويه الرمز، لكنه لا يتحقق من سلامة أو صحة أي رابط أو شبكة واي فاي أو عنوان دفع أو أي محتوى آخر. فتح الرابط أو الانضمام إلى الشبكة أو الدفع إلى العنوان قرارك أنت.',
    ),
    EulaSection(
      '٥. الرموز التي تنشئها',
      'أنت مسؤول عما ترمّزه. لا تستخدم التطبيق لإنشاء رموز مخالفة للقانون أو مضللة أو تنتحل شخصية غيرك.',
    ),
    EulaSection(
      '٦. خصوصيتك',
      'لا يجمع التطبيق أي شيء عنك ولا يرسل شيئًا إلى أي مكان. سجل القراءات محفوظ على هذا الجهاز، ويمكن حذفه من الإعدادات في أي وقت.',
    ),
    EulaSection(
      '٧. دون ضمان',
      'يُقدَّم Ryovx Scan كما هو، دون أي ضمان من أي نوع. ولا يَعِد Ryovx بأن كل رمز سيُقرأ، ولا بأن الرمز الذي ينشئه سيُقرأ على كل جهاز، ولا بأن المحتوى المقروء من رمز آمن.',
    ),
    EulaSection(
      '٨. حدود المسؤولية',
      'بالقدر الذي يسمح به القانون، لا يُسأل Ryovx عن أي خسارة أو ضرر ينشأ عن استخدامك التطبيق أو عن محتوى قرأته أو أنشأته. ولا يحد أي شيء هنا من حقوقك المقررة في قانون حماية المستهلك في بلدك.',
    ),
    EulaSection(
      '٩. تغيير هذه الشروط',
      'قد تتغير هذه الشروط مع إصدار جديد. وعندها يعرض التطبيق النسخة الجديدة ويطلب موافقتك قبل أن تكمل.',
    ),
    EulaSection(
      '١٠. إنهاء الترخيص',
      'يمكنك إنهاؤه في أي وقت بإزالة التطبيق. وينتهي أيضًا إذا خالفت هذه الشروط.',
    ),
    EulaSection(
      '١١. القانون والتواصل',
      'تخضع هذه الشروط لقوانين جمهورية مصر العربية. ويمكن طرح الأسئلة على github.com/Ryovx/scan/issues.',
    ),
  ],
  'fr': [
    EulaSection(
      '1. Ce contrat',
      "Ce contrat de licence utilisateur final est conclu entre vous et Ryovx pour l'application Ryovx Scan. Installer ou utiliser l'application vaut acceptation. Si vous ne l'acceptez pas, n'utilisez pas l'application.",
    ),
    EulaSection(
      '2. La licence accordée',
      "Ryovx vous accorde une licence personnelle, non exclusive et non transférable d'utiliser Ryovx Scan sur les appareils que vous possédez ou contrôlez, à titre gratuit. L'application est publiée sous la GNU General Public License v3.0, et cette licence régit son code source.",
    ),
    EulaSection(
      "3. Ce que fait l'application",
      "Ryovx Scan lit les codes QR et les codes-barres avec la caméra et dessine les codes que vous lui demandez de créer. Elle n'a aucune autorisation réseau, aucun compte et aucune mesure d'audience. Tout ce qu'elle lit ou crée reste sur votre appareil.",
    ),
    EulaSection(
      "4. Les codes viennent d'autres personnes",
      "Un code est écrit par celui qui l'a fabriqué. Ryovx Scan vous montre ce qu'il contient, mais ne vérifie pas qu'un lien, un réseau Wi-Fi, une adresse de paiement ou tout autre contenu est sûr ou vrai. Ouvrir un lien, rejoindre un réseau ou payer une adresse reste votre décision.",
    ),
    EulaSection(
      '5. Les codes que vous créez',
      "Vous êtes responsable de ce que vous encodez. N'utilisez pas l'application pour créer des codes illicites ou trompeurs, ni pour usurper l'identité de quelqu'un d'autre.",
    ),
    EulaSection(
      '6. Votre vie privée',
      "L'application ne collecte rien sur vous et n'envoie rien nulle part. L'historique des scans est stocké sur cet appareil et peut être supprimé à tout moment depuis les réglages.",
    ),
    EulaSection(
      '7. Absence de garantie',
      "Ryovx Scan est fourni en l'état, sans garantie d'aucune sorte. Ryovx ne promet pas que chaque code sera lu, qu'un code créé sera lisible sur tous les appareils, ni que le contenu lu dans un code est sûr.",
    ),
    EulaSection(
      '8. Limites de responsabilité',
      "Dans la mesure permise par la loi, Ryovx n'est pas responsable des pertes ou dommages résultant de votre usage de l'application ou des contenus que vous avez scannés ou créés. Rien ici ne limite les droits que vous tenez de la loi sur la consommation de votre pays.",
    ),
    EulaSection(
      '9. Modification de ces conditions',
      "Ces conditions peuvent changer avec une nouvelle version. Le cas échéant, l'application affiche la nouvelle version et vous demande de l'accepter avant de continuer.",
    ),
    EulaSection(
      '10. Fin de la licence',
      "Vous pouvez y mettre fin à tout moment en désinstallant l'application. Elle prend aussi fin si vous enfreignez ces conditions.",
    ),
    EulaSection(
      '11. Droit applicable et contact',
      "Ces conditions sont régies par le droit de la République arabe d'Égypte. Les questions peuvent être posées sur github.com/Ryovx/scan/issues.",
    ),
  ],
  'tr': [
    EulaSection(
      '1. Bu sözleşme',
      "Bu Son Kullanıcı Lisans Sözleşmesi, Ryovx Scan uygulaması için sizinle Ryovx arasında yapılmıştır. Uygulamayı kurmak veya kullanmak kabul ettiğiniz anlamına gelir. Kabul etmiyorsanız uygulamayı kullanmayın.",
    ),
    EulaSection(
      '2. Size verilen lisans',
      "Ryovx, sahip olduğunuz veya denetlediğiniz cihazlarda Ryovx Scan'i kullanmanız için size ücretsiz, kişisel, münhasır olmayan ve devredilemez bir lisans verir. Uygulama GNU General Public License v3.0 ile yayımlanır ve kaynak kodu bu lisansla yönetilir.",
    ),
    EulaSection(
      '3. Uygulama ne yapar',
      "Ryovx Scan QR kodları ve barkodları kamerayla okur, oluşturmasını istediğiniz kodları çizer. Ağ izni yoktur, hesabı yoktur, ölçümleme yapmaz. Okuduğu veya oluşturduğu her şey cihazınızda kalır.",
    ),
    EulaSection(
      '4. Kodlar başkalarından gelir',
      "Bir kodu onu üreten yazar. Ryovx Scan kodun içeriğini gösterir, ancak bir bağlantının, Wi-Fi ağının, ödeme adresinin veya başka bir içeriğin güvenli ya da doğru olduğunu denetlemez. Bağlantı açmak, ağa katılmak veya adrese ödeme yapmak sizin kararınızdır.",
    ),
    EulaSection(
      '5. Oluşturduğunuz kodlar',
      "Kodladığınız içerikten siz sorumlusunuz. Uygulamayı hukuka aykırı, yanıltıcı veya başkasının kimliğine bürünen kodlar oluşturmak için kullanmayın.",
    ),
    EulaSection(
      '6. Gizliliğiniz',
      "Uygulama sizinle ilgili hiçbir şey toplamaz ve hiçbir yere bir şey göndermez. Okuma geçmişi bu cihazda saklanır ve ayarlardan her zaman silinebilir.",
    ),
    EulaSection(
      '7. Garanti yok',
      "Ryovx Scan olduğu gibi sunulur, hiçbir garanti verilmez. Ryovx her kodun okunacağını, oluşturduğu bir kodun her cihazda okunacağını veya bir koddan okunan içeriğin güvenli olduğunu taahhüt etmez.",
    ),
    EulaSection(
      '8. Sorumluluğun sınırları',
      "Yasanın izin verdiği ölçüde Ryovx, uygulamayı kullanmanızdan veya okuduğunuz ya da oluşturduğunuz içerikten doğan kayıp ve zararlardan sorumlu değildir. Buradaki hiçbir hüküm, yaşadığınız yerdeki tüketici hukukundan doğan haklarınızı sınırlamaz.",
    ),
    EulaSection(
      '9. Koşulların değişmesi',
      "Bu koşullar yeni bir sürümle değişebilir. Değiştiğinde uygulama yeni sürümü gösterir ve devam etmeden önce kabul etmenizi ister.",
    ),
    EulaSection(
      '10. Lisansın sona ermesi',
      "Uygulamayı kaldırarak istediğiniz zaman sona erdirebilirsiniz. Bu koşulları ihlal ederseniz de sona erer.",
    ),
    EulaSection(
      '11. Uygulanacak hukuk ve iletişim',
      "Bu koşullar Mısır Arap Cumhuriyeti hukukuna tabidir. Sorular github.com/Ryovx/scan/issues adresinden iletilebilir.",
    ),
  ],
  'ur': [
    EulaSection(
      '1. یہ معاہدہ',
      'یہ اختتامی صارف لائسنس معاہدہ ایپ Ryovx Scan کے بارے میں آپ اور Ryovx کے درمیان ہے۔ ایپ انسٹال کرنے یا استعمال کرنے کا مطلب ہے کہ آپ اسے قبول کرتے ہیں۔ اگر قبول نہیں کرتے تو ایپ استعمال نہ کریں۔',
    ),
    EulaSection(
      '2. جو لائسنس آپ کو ملتا ہے',
      'Ryovx آپ کو اپنے یا اپنے کنٹرول والے آلات پر Ryovx Scan استعمال کرنے کے لیے مفت، ذاتی، غیر خصوصی اور ناقابلِ منتقلی لائسنس دیتا ہے۔ ایپ GNU General Public License v3.0 کے تحت شائع ہوتی ہے اور اس کا سورس کوڈ اسی لائسنس کے تابع ہے۔',
    ),
    EulaSection(
      '3. ایپ کیا کرتی ہے',
      'Ryovx Scan کیمرے سے QR کوڈز اور بارکوڈز پڑھتی ہے اور آپ کی درخواست پر کوڈ بناتی ہے۔ اس کے پاس نیٹ ورک کی اجازت، اکاؤنٹ اور تجزیات نہیں ہیں۔ جو کچھ یہ پڑھتی یا بناتی ہے وہ آپ کے آلے پر ہی رہتا ہے۔',
    ),
    EulaSection(
      '4. کوڈز دوسروں سے آتے ہیں',
      'کوڈ وہی لکھتا ہے جو اسے بناتا ہے۔ Ryovx Scan آپ کو دکھاتی ہے کہ کوڈ میں کیا ہے، مگر یہ جانچتی نہیں کہ کوئی لنک، وائی فائی نیٹ ورک، ادائیگی کا پتہ یا کوئی اور مواد محفوظ یا درست ہے۔ لنک کھولنا، نیٹ ورک میں شامل ہونا یا کسی پتے پر ادائیگی کرنا آپ کا فیصلہ ہے۔',
    ),
    EulaSection(
      '5. آپ کے بنائے کوڈز',
      'آپ جو انکوڈ کرتے ہیں اس کے ذمہ دار آپ ہیں۔ ایپ کو غیر قانونی یا گمراہ کن کوڈز بنانے، یا کسی اور کی نقل کرنے کے لیے استعمال نہ کریں۔',
    ),
    EulaSection(
      '6. آپ کی رازداری',
      'ایپ آپ کے بارے میں کچھ جمع نہیں کرتی اور کہیں کچھ نہیں بھیجتی۔ اسکین کی تاریخ اسی آلے پر محفوظ ہوتی ہے اور ترتیبات سے کسی بھی وقت حذف کی جا سکتی ہے۔',
    ),
    EulaSection(
      '7. کوئی ضمانت نہیں',
      'Ryovx Scan جیسی ہے ویسی فراہم کی جاتی ہے، بغیر کسی ضمانت کے۔ Ryovx یہ وعدہ نہیں کرتا کہ ہر کوڈ پڑھا جائے گا، کہ اس کا بنایا کوڈ ہر آلے پر اسکین ہوگا، یا کہ کسی کوڈ سے پڑھا مواد محفوظ ہے۔',
    ),
    EulaSection(
      '8. ذمہ داری کی حد',
      'قانون کی اجازت کے مطابق Ryovx ایپ استعمال کرنے یا آپ کے پڑھے یا بنائے مواد سے ہونے والے نقصان کا ذمہ دار نہیں۔ یہاں کی کوئی بات آپ کے علاقے کے صارف قانون سے بننے والے حقوق کو محدود نہیں کرتی۔',
    ),
    EulaSection(
      '9. شرائط میں تبدیلی',
      'یہ شرائط نئی ریلیز کے ساتھ بدل سکتی ہیں۔ بدلنے پر ایپ نئی شرائط دکھاتی ہے اور جاری رکھنے سے پہلے قبول کرنے کو کہتی ہے۔',
    ),
    EulaSection(
      '10. لائسنس کا خاتمہ',
      'آپ ایپ ان انسٹال کر کے کسی بھی وقت اسے ختم کر سکتے ہیں۔ ان شرائط کی خلاف ورزی پر بھی یہ ختم ہو جاتا ہے۔',
    ),
    EulaSection(
      '11. قابلِ اطلاق قانون اور رابطہ',
      'یہ شرائط عرب جمہوریہ مصر کے قانون کے تابع ہیں۔ سوالات github.com/Ryovx/scan/issues پر بھیجے جا سکتے ہیں۔',
    ),
  ],
  'hi': [
    EulaSection(
      '1. यह अनुबंध',
      'यह अंतिम उपयोगकर्ता लाइसेंस अनुबंध ऐप Ryovx Scan के बारे में आपके और Ryovx के बीच है। ऐप इंस्टॉल करने या इस्तेमाल करने का मतलब है कि आप इसे स्वीकार करते हैं। अगर स्वीकार नहीं करते तो ऐप इस्तेमाल न करें।',
    ),
    EulaSection(
      '2. आपको मिलने वाला लाइसेंस',
      'Ryovx आपको अपने या अपने नियंत्रण वाले डिवाइस पर Ryovx Scan इस्तेमाल करने के लिए मुफ़्त, व्यक्तिगत, गैर-विशिष्ट और गैर-हस्तांतरणीय लाइसेंस देता है। ऐप GNU General Public License v3.0 के तहत प्रकाशित होता है और उसका सोर्स कोड उसी लाइसेंस के अधीन है।',
    ),
    EulaSection(
      '3. ऐप क्या करता है',
      'Ryovx Scan कैमरे से QR कोड और बारकोड पढ़ता है और आपके कहने पर कोड बनाता है। इसके पास नेटवर्क की अनुमति, खाता और एनालिटिक्स नहीं हैं। जो कुछ यह पढ़ता या बनाता है वह आपके डिवाइस पर ही रहता है।',
    ),
    EulaSection(
      '4. कोड दूसरों से आते हैं',
      'कोड वही लिखता है जो उसे बनाता है। Ryovx Scan आपको दिखाता है कि कोड में क्या है, पर यह नहीं जाँचता कि कोई लिंक, वाई-फ़ाई नेटवर्क, भुगतान का पता या कोई और सामग्री सुरक्षित या सही है। लिंक खोलना, नेटवर्क से जुड़ना या किसी पते पर भुगतान करना आपका फ़ैसला है।',
    ),
    EulaSection(
      '5. आपके बनाए कोड',
      'आप जो एन्कोड करते हैं उसके ज़िम्मेदार आप हैं। ऐप का इस्तेमाल गैरकानूनी या भ्रामक कोड बनाने, या किसी और का रूप धरने के लिए न करें।',
    ),
    EulaSection(
      '6. आपकी गोपनीयता',
      'ऐप आपके बारे में कुछ भी इकट्ठा नहीं करता और कहीं कुछ नहीं भेजता। स्कैन का इतिहास इसी डिवाइस पर रहता है और सेटिंग्स से कभी भी हटाया जा सकता है।',
    ),
    EulaSection(
      '7. कोई वारंटी नहीं',
      'Ryovx Scan जैसा है वैसा ही दिया जाता है, बिना किसी वारंटी के। Ryovx वादा नहीं करता कि हर कोड पढ़ा जाएगा, कि उसका बनाया कोड हर डिवाइस पर स्कैन होगा, या कि किसी कोड से पढ़ी सामग्री सुरक्षित है।',
    ),
    EulaSection(
      '8. ज़िम्मेदारी की सीमा',
      'कानून जितनी इजाज़त देता है, Ryovx ऐप इस्तेमाल करने या आपके पढ़े या बनाए कोड से होने वाले नुकसान का ज़िम्मेदार नहीं है। यहाँ की कोई बात आपके इलाके के उपभोक्ता कानून से मिलने वाले अधिकारों को सीमित नहीं करती।',
    ),
    EulaSection(
      '9. शर्तों में बदलाव',
      'ये शर्तें किसी नए रिलीज़ के साथ बदल सकती हैं। बदलने पर ऐप नई शर्तें दिखाता है और आगे बढ़ने से पहले उन्हें स्वीकार करने को कहता है।',
    ),
    EulaSection(
      '10. लाइसेंस का अंत',
      'आप ऐप अनइंस्टॉल करके कभी भी इसे ख़त्म कर सकते हैं। इन शर्तों के उल्लंघन पर भी यह ख़त्म हो जाता है।',
    ),
    EulaSection(
      '11. लागू कानून और संपर्क',
      'ये शर्तें अरब गणराज्य मिस्र के कानून के अधीन हैं। सवाल github.com/Ryovx/scan/issues पर भेजे जा सकते हैं।',
    ),
  ],
  'tl': [
    EulaSection(
      '1. Ang kasunduang ito',
      'Ang Kasunduan sa Lisensya ng End User na ito ay nasa pagitan mo at ng Ryovx para sa app na Ryovx Scan. Kapag ini-install o ginamit mo ang app, tinatanggap mo ito. Kung hindi mo ito tinatanggap, huwag gamitin ang app.',
    ),
    EulaSection(
      '2. Ang lisensyang ibinibigay sa iyo',
      'Binibigyan ka ng Ryovx ng personal, hindi eksklusibo, at hindi naililipat na lisensya para gamitin ang Ryovx Scan sa mga device na pag-aari mo o kontrolado mo, nang walang bayad. Nailalathala ang app sa ilalim ng GNU General Public License v3.0, at ang lisensyang iyon ang namamahala sa source code nito.',
    ),
    EulaSection(
      '3. Ang ginagawa ng app',
      'Nagbabasa ang Ryovx Scan ng QR code at barcode gamit ang camera at gumuguhit ng code na hinihiling mong gawin. Wala itong pahintulot sa network, walang account at walang analytics. Nananatili sa device mo ang lahat ng nababasa o nagagawa nito.',
    ),
    EulaSection(
      '4. Galing sa ibang tao ang mga code',
      'Ang gumawa ng code ang nagsulat nito. Ipinapakita sa iyo ng Ryovx Scan ang nilalaman ng code, pero hindi nito sinisiguro na ligtas o totoo ang isang link, Wi-Fi network, address ng bayad o anumang nilalaman. Desisyon mo ang pagbukas ng link, pagsali sa network o pagbabayad sa isang address.',
    ),
    EulaSection(
      '5. Mga code na ginawa mo',
      'Ikaw ang may pananagutan sa ini-encode mo. Huwag gamitin ang app para gumawa ng code na labag sa batas o nakapanlilinlang, o nagpapanggap na ibang tao.',
    ),
    EulaSection(
      '6. Ang privacy mo',
      'Wala itong kinokolekta tungkol sa iyo at wala itong ipinapadala kahit saan. Naka-save sa device na ito ang kasaysayan ng scan at mabubura ito sa Settings anumang oras.',
    ),
    EulaSection(
      '7. Walang warranty',
      'Ibinibigay ang Ryovx Scan kung ano ito, nang walang anumang warranty. Hindi nangangako ang Ryovx na mababasa ang bawat code, na mag-scan sa bawat device ang code na ginawa nito, o na ligtas ang nilalamang nabasa mula sa isang code.',
    ),
    EulaSection(
      '8. Hangganan ng pananagutan',
      "Hangga't pinapayagan ng batas, hindi mananagot ang Ryovx sa anumang pagkawala o pinsalang dulot ng paggamit mo ng app o ng nilalamang nabasa o nagawa mo. Walang bahagi dito ang naglilimita sa mga karapatan mo sa ilalim ng batas ng mamimili sa lugar mo.",
    ),
    EulaSection(
      '9. Pagbabago ng mga tuntunin',
      'Maaaring magbago ang mga tuntuning ito sa isang bagong release. Kapag nagbago, ipapakita ng app ang mga bagong tuntunin at hihilingin ang pagtanggap bago magpatuloy.',
    ),
    EulaSection(
      '10. Pagtatapos ng lisensya',
      'Maaari mong tapusin ito anumang oras sa pag-uninstall ng app. Natatapos din ito kapag nilabag mo ang mga tuntuning ito.',
    ),
    EulaSection(
      '11. Batas na gagamitin at pakikipag-ugnayan',
      'Ang mga tuntuning ito ay nasa ilalim ng batas ng Arab Republic of Egypt. Maaaring ipadala ang mga tanong sa github.com/Ryovx/scan/issues.',
    ),
  ],
  'id': [
    EulaSection(
      '1. Perjanjian ini',
      'Perjanjian Lisensi Pengguna Akhir ini adalah antara Anda dan Ryovx untuk aplikasi Ryovx Scan. Memasang atau memakai aplikasi berarti Anda menerimanya. Jika tidak menerimanya, jangan pakai aplikasi ini.',
    ),
    EulaSection(
      '2. Lisensi yang Anda dapat',
      'Ryovx memberi Anda lisensi pribadi, non-eksklusif, dan tidak dapat dialihkan untuk memakai Ryovx Scan di perangkat yang Anda miliki atau kendalikan, tanpa biaya. Aplikasi ini diterbitkan di bawah GNU General Public License v3.0, dan lisensi itu mengatur kode sumbernya.',
    ),
    EulaSection(
      '3. Apa yang dilakukan aplikasi',
      'Ryovx Scan membaca kode QR dan barcode dengan kamera serta menggambar kode yang Anda minta. Aplikasi ini tidak punya izin jaringan, akun, atau analitik. Semua yang dibaca atau dibuatnya tetap di perangkat Anda.',
    ),
    EulaSection(
      '4. Kode datang dari orang lain',
      'Kode ditulis oleh yang membuatnya. Ryovx Scan menunjukkan isi kode, tetapi tidak memeriksa bahwa tautan, jaringan Wi-Fi, alamat pembayaran, atau isi lain aman atau benar. Membuka tautan, bergabung ke jaringan, atau membayar ke sebuah alamat adalah keputusan Anda.',
    ),
    EulaSection(
      '5. Kode yang Anda buat',
      'Anda bertanggung jawab atas apa yang Anda kodekan. Jangan memakai aplikasi untuk membuat kode yang melanggar hukum atau menyesatkan, atau yang menyamar sebagai orang lain.',
    ),
    EulaSection(
      '6. Privasi Anda',
      'Aplikasi tidak mengumpulkan apa pun tentang Anda dan tidak mengirim apa pun ke mana pun. Riwayat pindaian disimpan di perangkat ini dan bisa dihapus dari Pengaturan kapan saja.',
    ),
    EulaSection(
      '7. Tanpa jaminan',
      'Ryovx Scan disediakan apa adanya, tanpa jaminan apa pun. Ryovx tidak menjanjikan setiap kode akan terbaca, kode yang dibuatnya akan terpindai di setiap perangkat, atau isi yang dibaca dari sebuah kode aman.',
    ),
    EulaSection(
      '8. Batas tanggung jawab',
      'Sejauh diizinkan hukum, Ryovx tidak bertanggung jawab atas kerugian yang timbul dari pemakaian aplikasi ini atau dari isi yang Anda baca atau buat. Tidak ada bagian di sini yang membatasi hak Anda berdasarkan hukum perlindungan konsumen di tempat Anda.',
    ),
    EulaSection(
      '9. Perubahan ketentuan',
      'Ketentuan ini bisa berubah pada rilis baru. Saat berubah, aplikasi menampilkan ketentuan baru dan meminta Anda menerimanya sebelum melanjutkan.',
    ),
    EulaSection(
      '10. Berakhirnya lisensi',
      'Anda bisa mengakhirinya kapan saja dengan menghapus pasang aplikasi ini. Lisensi juga berakhir jika Anda melanggar ketentuan ini.',
    ),
    EulaSection(
      '11. Hukum yang berlaku dan kontak',
      'Ketentuan ini diatur oleh hukum Republik Arab Mesir. Pertanyaan bisa dikirim ke github.com/Ryovx/scan/issues.',
    ),
  ],
  'ja': [
    EulaSection(
      '1. 本契約について',
      '本エンドユーザーライセンス契約は、アプリ「Ryovx Scan」について、お客様と Ryovx との間で結ばれるものです。本アプリをインストールまたは使用した時点で、本契約に同意したものとみなします。同意できない場合は本アプリを使用しないでください。',
    ),
    EulaSection(
      '2. 許諾されるライセンス',
      'Ryovx は、お客様が所有または管理する端末で Ryovx Scan を使用するための、個人的・非独占的・譲渡不能なライセンスを無償で許諾します。本アプリは GNU General Public License v3.0 の下で公開されており、そのソースコードには同ライセンスが適用されます。',
    ),
    EulaSection(
      '3. 本アプリの機能',
      'Ryovx Scan はカメラで QR コードとバーコードを読み取り、作成を求められたコードを描画します。ネットワーク権限、アカウント、解析機能はありません。読み取った内容も作成した内容も、すべて端末内に留まります。',
    ),
    EulaSection(
      '4. コードは他人が作ったものです',
      'コードは作成した人が書いた内容です。Ryovx Scan はコードの内容を表示しますが、リンク、Wi-Fi ネットワーク、支払先アドレスその他の内容が安全か正しいかを確認するものではありません。リンクを開くか、ネットワークに接続するか、送金するかはお客様の判断です。',
    ),
    EulaSection(
      '5. お客様が作成するコード',
      '何をコード化するかはお客様の責任です。違法または誤解を招く内容、他人になりすます内容のコード作成に本アプリを使用しないでください。',
    ),
    EulaSection(
      '6. プライバシー',
      '本アプリはお客様に関する情報を収集せず、どこにも送信しません。読み取り履歴は本端末に保存され、設定からいつでも削除できます。',
    ),
    EulaSection(
      '7. 無保証',
      'Ryovx Scan は現状のまま提供され、いかなる保証も伴いません。すべてのコードが読み取れること、作成したコードがすべての端末で読み取れること、コードから読み取った内容が安全であることを Ryovx は保証しません。',
    ),
    EulaSection(
      '8. 責任の制限',
      '法律が認める範囲で、Ryovx は本アプリの使用、または読み取り・作成した内容に起因する損失や損害について責任を負いません。本項は、お客様の居住地の消費者法上の権利を制限するものではありません。',
    ),
    EulaSection(
      '9. 本契約の変更',
      '本契約は新しいリリースで変更されることがあります。変更した場合は、新しい版を表示し、続行前に同意を求めます。',
    ),
    EulaSection(
      '10. ライセンスの終了',
      '本アプリを削除することで、いつでも終了できます。本契約に違反した場合にも終了します。',
    ),
    EulaSection(
      '11. 準拠法と連絡先',
      '本契約はエジプト・アラブ共和国の法律に準拠します。ご質問は github.com/Ryovx/scan/issues までお寄せください。',
    ),
  ],
  'zh': [
    EulaSection(
      '1. 本协议',
      '本最终用户许可协议由你与 Ryovx 就 Ryovx Scan 应用订立。安装或使用本应用即表示你接受本协议。如不接受，请勿使用本应用。',
    ),
    EulaSection(
      '2. 授予你的许可',
      'Ryovx 授予你一项个人、非独占、不可转让的许可，允许你在自己拥有或控制的设备上免费使用 Ryovx Scan。本应用依据 GNU 通用公共许可证第 3 版发布，其源代码适用该许可证。',
    ),
    EulaSection(
      '3. 本应用的功能',
      'Ryovx Scan 使用摄像头读取二维码和条形码，并绘制你要求创建的码。它没有网络权限，没有账户，也没有统计分析。它读取或创建的一切都留在你的设备上。',
    ),
    EulaSection(
      '4. 码由他人制作',
      '码的内容由制作者写入。Ryovx Scan 会显示码中的内容，但不核实其中的链接、Wi-Fi 网络、收款地址或其他内容是否安全、是否属实。是否打开链接、连接网络或付款，由你决定。',
    ),
    EulaSection(
      '5. 你创建的码',
      '你对所编码的内容负责。请勿使用本应用创建违法、误导他人或冒用他人身份的码。',
    ),
    EulaSection(
      '6. 你的隐私',
      '本应用不收集你的任何信息，也不向任何地方发送信息。扫描记录保存在本设备上，可随时在设置中删除。',
    ),
    EulaSection(
      '7. 不提供担保',
      'Ryovx Scan 按现状提供，不附带任何形式的担保。Ryovx 不保证每个码都能被读取，不保证生成的码在每台设备上都能扫描，也不保证从码中读取的内容是安全的。',
    ),
    EulaSection(
      '8. 责任限制',
      '在法律允许的范围内，Ryovx 对你使用本应用、或你扫描或创建的内容所造成的损失不承担责任。本协议不限制你依所在地区消费者法律享有的权利。',
    ),
    EulaSection(
      '9. 条款变更',
      '本条款可能随新版本变更。变更时，应用会显示新版本，并在你继续使用前请你接受。',
    ),
    EulaSection(
      '10. 许可的终止',
      '你可以随时卸载本应用以终止本许可。如你违反本条款，许可亦告终止。',
    ),
    EulaSection(
      '11. 适用法律与联系方式',
      '本条款受阿拉伯埃及共和国法律管辖。如有疑问，请前往 github.com/Ryovx/scan/issues 提出。',
    ),
  ],
};

List<EulaSection> eulaSections(String languageCode) => _eulaSections[languageCode] ?? _eulaSections['en']!;
