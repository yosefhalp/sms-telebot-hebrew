// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get action_cancel => 'ביטול';

  @override
  String get action_close => 'סגירה';

  @override
  String get action_continue => 'המשך';

  @override
  String get action_delete => 'מחיקה';

  @override
  String get action_duplicate => 'שכפול';

  @override
  String get action_exit => 'יציאה';

  @override
  String get action_save => 'שמירה';

  @override
  String get action_test => 'בדיקה';

  @override
  String get msg_list => 'הודעות';

  @override
  String get msg_welcome => 'יש ללחוץ על התחלה\nכדי להפעיל את המעקב';

  @override
  String get msg_empty => 'אין הודעות\nמ־24 השעות האחרונות';

  @override
  String get msg_hello => 'שלום! ^._.^';

  @override
  String get msg_received => 'התקבלו';

  @override
  String get msg_sent => 'הועברו';

  @override
  String get msg_start => 'התחלה';

  @override
  String get msg_stop => 'עצירה';

  @override
  String get rule => 'כלל';

  @override
  String get rule_add => 'הוספת כלל';

  @override
  String get rule_copySuffix => 'עותק';

  @override
  String get rule_deleteHeader => 'למחוק את הכלל?';

  @override
  String get rule_deleteText => 'לא ניתן לבטל את הפעולה הזו.';

  @override
  String get rule_noParams => 'יש להגדיר את הכלל לפני הפעלתו.';

  @override
  String get rules => 'כללים';

  @override
  String get rules_empty => 'עדיין אין כללים.\nאפשר להוסיף את הכלל הראשון!';

  @override
  String get rules_setup => 'הגדרת כלל';

  @override
  String get config => 'הגדרות';

  @override
  String get connection => 'חיבור';

  @override
  String get tbot_token => 'אסימון הבוט';

  @override
  String get tbot_chatId => 'מזהה השיחה';

  @override
  String get tbot_chatIdInfo => 'ברירת מחדל: זיהוי אוטומטי';

  @override
  String get tbot_server => 'כתובת השרת';

  @override
  String tbot_serverInfo(Object url) {
    return 'ברירת מחדל: \u2066$url\u2069';
  }

  @override
  String get ntfy_topic => 'נושא';

  @override
  String get ntfy_priority => 'עדיפות';

  @override
  String get ntfy_priority_01 => 'מזערית';

  @override
  String get ntfy_priority_02 => 'נמוכה';

  @override
  String get ntfy_priority_03 => 'רגילה';

  @override
  String get ntfy_priority_04 => 'גבוהה';

  @override
  String get ntfy_priority_05 => 'מרבית';

  @override
  String get ntfy_token => 'אסימון גישה';

  @override
  String get ntfy_tokenInfo => 'אסימון Bearer; ברירת מחדל: ללא אסימון';

  @override
  String get ntfy_server => 'כתובת השרת';

  @override
  String ntfy_serverInfo(Object url) {
    return 'ברירת מחדל: \u2066$url\u2069';
  }

  @override
  String get smtp_host => 'שרת SMTP';

  @override
  String get smtp_protocol => 'פרוטוקול';

  @override
  String get smtp_protocolEmpty => 'ללא';

  @override
  String get smtp_port => 'יציאה';

  @override
  String get smtp_insecureTls => 'בדיקת אישורים מקלה';

  @override
  String get smtp_insecureTlsInfo =>
      'יש להפעיל רק במקרה של שגיאות חיבור, במיוחד במכשירים ישנים. אפשרות זו מפחיתה את אבטחת החיבור.';

  @override
  String get smtp_login => 'שם משתמש';

  @override
  String get smtp_loginInfo => 'בדרך כלל כתובת הדוא״ל המלאה';

  @override
  String get smtp_password => 'סיסמה';

  @override
  String get smtp_passwordInfo => 'בדרך כלל סיסמה ייעודית לאפליקציות';

  @override
  String get smtp_fromEmail => 'כתובת דוא״ל של השולח';

  @override
  String get smtp_fromEmailInfo => 'ברירת מחדל: שם המשתמש';

  @override
  String get smtp_toEmail => 'כתובת דוא״ל של הנמען';

  @override
  String get smtp_toEmailInfo => 'ברירת מחדל: שם המשתמש';

  @override
  String get smtp_subject => 'נושא ההודעה';

  @override
  String get smtp_subjectInfo => 'ברירת מחדל: אוטומטי';

  @override
  String get sms_receiver => 'נמען';

  @override
  String get sms_number => 'מספר טלפון';

  @override
  String get sms_numberInfo => 'לדוגמה: \u2066+12345678900\u2069';

  @override
  String get filters => 'מסננים';

  @override
  String get filters_off => 'כבוי';

  @override
  String get filters_whitelist => 'רשימת היתרים';

  @override
  String get filters_blacklist => 'רשימת חסימות';

  @override
  String get filters_sender => 'שולח';

  @override
  String get filters_senderInfo => 'הוספת מסננים למספרים או לשמות';

  @override
  String get filters_text => 'הודעה';

  @override
  String get filters_textInfo => 'הוספת מסנני טקסט';

  @override
  String get options => 'אפשרויות';

  @override
  String get options_priority => 'עדיפות הכלל';

  @override
  String get options_priorityInfo =>
      'הכלל לא יופעל אם מופעל כלל בעדיפות גבוהה יותר';

  @override
  String get options_priority_01 => 'הגבוהה ביותר';

  @override
  String get options_priority_02 => 'גבוהה';

  @override
  String get options_priority_03 => 'בינונית';

  @override
  String get options_priority_04 => 'נמוכה';

  @override
  String get options_priority_05 => 'הנמוכה ביותר';

  @override
  String get settings => 'הגדרות';

  @override
  String get settings_forwardEvents => 'אירועים להעברה';

  @override
  String get settings_forwardSms => 'הודעות SMS נכנסות';

  @override
  String get settings_forwardCalls => 'שיחות נכנסות';

  @override
  String get settings_forwardPushes => 'התראות מאפליקציות';

  @override
  String get settings_notifyLowBattery => 'סוללה חלשה';

  @override
  String get settings_notifyChargerState => 'חיבור המטען';

  @override
  String get settings_enableForeground => 'פעולה רציפה ברקע';

  @override
  String get settings_attachSimInfo => 'צירוף פרטי SIM';

  @override
  String get settings_format => 'תבנית ההודעה';

  @override
  String get settings_formatDefault => 'ברירת מחדל';

  @override
  String get settings_formatPaste => 'הדבקה';

  @override
  String get settings_formatPreview => 'תצוגה מקדימה';

  @override
  String get settings_formatReset => 'איפוס';

  @override
  String get settings_formatError => 'מבנה התבנית אינו תקין.';

  @override
  String get settings_deviceLabel => 'תווית המכשיר';

  @override
  String get settings_deviceLabelInfo => 'ברירת מחדל: ללא תווית';

  @override
  String get pushed_apps => 'אפליקציות';

  @override
  String get pushed_search => 'חיפוש';

  @override
  String pushed_total(Object count) {
    return 'סך הכול: $count';
  }

  @override
  String pushed_selected(Object count) {
    return 'נבחרו: $count';
  }

  @override
  String get pushed_notFound => 'לא נמצאו אפליקציות';

  @override
  String get help_about => 'אודות';

  @override
  String get help_appInfo =>
      'העברה חכמה של הודעות SMS ושיחות נכנסות, התראות מאפליקציות והתראות על מצב הסוללה.';

  @override
  String get help_info => 'מבוא';

  @override
  String get help_info_01 =>
      'אפשר להעביר הודעות ל־Telegram, ל־ntfy, לדוא״ל או באמצעות SMS, ולהגדיר בקלות כמה יעדים.';

  @override
  String get help_info_02 =>
      'הכללים קובעים מה להעביר ולאן. אפשר לשכפל, להפעיל או לכבות אותם לפי הצורך.';

  @override
  String get help_info_03 =>
      'ההודעות מועברות לפי הכללים הפעילים. אם החיבור נכשל, למשל כשאין אינטרנט, האפליקציה מנסה שוב באופן אוטומטי.';

  @override
  String get help_opts_01 =>
      'תחילה יש לבחור את האירועים למעקב. עבור התראות מאפליקציות, יש לבחור גם את האפליקציות הרצויות. לכל אירוע האפליקציה יוצרת הודעה ומעבירה אותה לפי הכללים שהוגדרו.';

  @override
  String get help_opts_02 =>
      'פעולה רציפה ברקע משפרת את אמינות ההעברה, במיוחד של התראות מערכת, אך צורכת יותר סוללה. תופיע התראה קבועה בלוח ההתראות. מומלץ להפעיל רק כשיש צורך.';

  @override
  String get help_opts_03 =>
      'הפעלת האפשרות תצרף פרטי כרטיס SIM, כולל חריץ ומפעיל, להודעות SMS ולשיחות נכנסות שמועברות. במערכות מסוימות פרטי ה־SIM אינם זמינים, במיוחד בשיחות.';

  @override
  String get help_opts_04 =>
      'כדי לשנות את מבנה ההודעה, יש להוריד את קובץ התבנית, לערוך אותו ולהדביק את תוכנו בהגדרות.';

  @override
  String get help_opts_04h => 'הורדת תבנית';

  @override
  String get help_opts_05 =>
      'בהעברה מכמה טלפונים, אפשר להגדיר תווית לכל מכשיר. התווית תצורף לכל הודעה לזיהוי קל של המכשיר.';

  @override
  String get help_opts_06 =>
      'כדאי לבטל את מיטוב הסוללה עבור האפליקציה כדי שהמערכת לא תגביל את פעילותה ברקע.';

  @override
  String get help_rule_01 =>
      'יש לבדוק את ההגדרות ולשמור אותן. בדיקה מוצלחת תשלח הודעת ברכה. לאחר מכן יש להפעיל את הכלל ברשימה וללחוץ על התחלה כדי להתחיל בהעברה.';

  @override
  String get help_tbot_01 =>
      'אין עדיין בוט? אפשר ליצור בוט דרך \u2066@BotFather\u2069 ב־Telegram ולקבל אסימון API.';

  @override
  String get help_tbot_02 =>
      'יש לפתוח שיחה עם הבוט באפליקציית Telegram ולשלוח הודעה כלשהי. כך ניתן יהיה לזהות את מזהה השיחה באופן אוטומטי.';

  @override
  String get help_tbot_03 =>
      'יש להוסיף כלל מסוג Telegram ולהדביק את האסימון. אפשר גם להזין את מזהה השיחה ידנית.';

  @override
  String get help_tbot_04 =>
      'אפשר להזין כתובת של שרת API אחר במקום השרת הרשמי של Telegram.';

  @override
  String help_ntfy_01(Object url) {
    return 'באפליקציית ntfy או באתר שלה (\u2066$url\u2069), יש להירשם לנושא חדש ששמו קשה לניחוש.';
  }

  @override
  String get help_ntfy_02 =>
      'יש ליצור כלל ולהזין את שם הנושא. אפשר גם להגדיר את עדיפות ההתראה.';

  @override
  String get help_ntfy_03 =>
      'נושאים ציבוריים נגישים לכל מי שיודע את שמם. לשיפור האבטחה, מומלץ להשתמש באימות ובאסימון גישה.';

  @override
  String get help_ntfy_04 =>
      'ברירת המחדל היא השרת הרשמי ntfy.sh, אך אפשר להגדיר שרת אחר.';

  @override
  String get help_smtp_01 =>
      'מומלץ ליצור חשבון דוא״ל ייעודי להעברה, ולא כתובת חלופית. הדבר חשוב במיוחד ב־Gmail ובשירותים דומים.';

  @override
  String get help_smtp_02 =>
      'יש להוסיף כלל ולהזין את פרטי ה־SMTP. רוב הספקים דורשים סיסמה ייעודית לאפליקציות, שאפשר ליצור בהגדרות האבטחה של החשבון.';

  @override
  String get help_sms_01 =>
      'האפליקציה יכולה להעביר אירועים כהודעות SMS יוצאות למספרי טלפון מוגדרים.';

  @override
  String get help_sms_02 =>
      'יש להוסיף כלל ולהזין את מספר הנמען. במספרים ניידים יש להשתמש בתבנית בינלאומית המתחילה ב־\u2066+\u2069.';

  @override
  String get help_sms_03 =>
      'הודעות SMS יוצאות נשלחות באמצעות כרטיס ה־SIM שמוגדר כברירת המחדל בהגדרות הטלפון.';

  @override
  String get help_filters => 'מסננים';

  @override
  String get help_filters_01 =>
      'לכל כלל אפשר להגדיר מסננים לשולח או לטקסט ההודעה. מסנן מופעל כאשר מספר השולח, שמו או טקסט ההודעה מכילים את מילות המפתח שהוגדרו.';

  @override
  String get help_filters_02 =>
      'ברשימת היתרים, ההודעה מועברת אם יש התאמה למסנן אחד לפחות. ברשימת חסימות, ההודעה נחסמת אם יש התאמה למסנן כלשהו. שימו לב: רשימת היתרים ללא מסננים חוסמת את כל ההודעות.';

  @override
  String get help_filters_03 =>
      'כדי להשתמש בביטוי רגולרי, יש לתחום אותו בסימני \u2066//\u2069. לדוגמה, הביטוי \u2066/^\\d*555\$/\u2069 מתאים לכל המספרים שמסתיימים ב־555.';

  @override
  String get help_filters_04 =>
      'כדי לבדוק את המסננים, יש להזין שולח או טקסט לדוגמה וללחוץ על כפתור הבדיקה. התוצאה תראה אם נמצאה התאמה.';

  @override
  String get help_filters_05 =>
      'המסננים שהוגדרו חלים על כל סוגי האירועים, ולא רק על הודעות SMS נכנסות.';

  @override
  String get help_options_01 =>
      'עדיפות הכלל קובעת את סדר העיבוד. אם כלל הופעל וההודעה נשלחה, המערכת מדלגת על כללים בעדיפות נמוכה יותר. כללים בעלי אותה עדיפות מופעלים במקביל.';

  @override
  String get consent_welcome =>
      'ברוכים הבאים!\nהמשך השימוש מאשר שקראתם את המידע הבא:';

  @override
  String get consent_item_01 =>
      'האפליקציה פועלת אך ורק לפי ההגדרות שלכם. בהתאם לתכונות שתפעילו, היא עשויה לקרוא הודעות SMS נכנסות, שיחות או התראות, ולשלוח הודעות SMS למספרים שהגדרתם.';

  @override
  String get consent_item_02 =>
      'הנתונים מועברים רק לכתובות השרתים שמוגדרות בכללי ההעברה. האפליקציה אינה משתמשת בערוצי תקשורת נסתרים ואינה אוספת נתוני שימוש.';

  @override
  String get consent_item_03 =>
      'הרשאות רגישות מתבקשות רק בעת הפעלת התכונות שזקוקות להן.';

  @override
  String get consent_details => 'מידע נוסף: ';

  @override
  String get consent_privacyPolicy => 'מדיניות פרטיות';

  @override
  String get error_badRequest => 'השרת דחה את הבקשה. יש לבדוק את פרטי החיבור.';

  @override
  String get error_forbidden => 'שגיאת הרשאה. יש לבדוק את הרשאות הגישה.';

  @override
  String get error_invalidParams => 'פרטי החיבור אינם תקינים.';

  @override
  String get error_networkError =>
      'שגיאת חיבור. יש לבדוק את חיבור האינטרנט או את הגדרות הרשת.';

  @override
  String get error_networkTimeout =>
      'תם הזמן שהוקצב לבקשה. יש לבדוק את הרשת או את פרטי החיבור.';

  @override
  String get error_rateLimited =>
      'מספר הבקשות חרג מהמכסה. יש לנסות שוב מאוחר יותר.';

  @override
  String get error_serverError => 'שגיאת שרת. יש לנסות שוב מאוחר יותר.';

  @override
  String get error_smtpAddressRejected =>
      'השרת דחה את כתובת הדוא״ל של השולח או הנמען. יש לבדוק את הכתובות.';

  @override
  String get error_smtpError => 'השרת החזיר שגיאה. יש לבדוק את פרטי החיבור.';

  @override
  String get error_smtp_unauthorized =>
      'שגיאת גישה. יש לבדוק את שם המשתמש והסיסמה.';

  @override
  String get error_tbot_conflict =>
      'לא ניתן לקבל את מזהה השיחה. יש להסיר את ה־webhook הפעיל או להזין את המזהה ידנית.';

  @override
  String get error_tbot_forbidden =>
      'שגיאת הרשאה. יש לוודא שלבוט יש גישה לשיחה.';

  @override
  String get error_tbot_unauthorized => 'שגיאת גישה. יש לבדוק את האסימון.';

  @override
  String get error_tbot_uninitialized =>
      'לא ניתן לקבל את מזהה השיחה. יש להתחיל שיחה עם הבוט ב־Telegram ולנסות שוב.';

  @override
  String get error_unauthorized => 'שגיאת גישה. יש לבדוק את פרטי ההתחברות.';

  @override
  String get error_unexpectedError => 'לא ניתן להשלים את הפעולה.';

  @override
  String error_unknownProvider(Object provider) {
    return 'ספק לא מוכר: \u2066$provider\u2069';
  }

  @override
  String get error_secretsError =>
      'לא ניתן לגשת לאחסון המאובטח. יש לנסות שוב. אם השגיאה נמשכת, יש להפעיל את האפליקציה מחדש ולבדוק את הסיסמאות והאסימונים בכללי ההעברה.';

  @override
  String get warn_secretsRecovered =>
      'האחסון המאובטח שוחזר לאחר קריסה. ייתכן שסיסמאות או אסימונים שנשמרו נמחקו. יש לבדוק את כללי ההעברה ולהזין שוב את הפרטים.';

  @override
  String get warn_permissionsRequired =>
      'כדי להתחיל במעקב, יש להעניק את ההרשאות הנדרשות.';
}
