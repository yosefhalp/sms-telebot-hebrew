import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../pages/setup_guide_page.dart';

class YosefCredit extends StatelessWidget {
  const YosefCredit({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final border = BorderRadius.circular(18);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: border,
        border: Border.all(color: const Color(0x9900D4FF)),
        gradient: const LinearGradient(
          colors: [Color(0xFF111827), Color(0xFF0F6B8A), Color(0xFF10233F)],
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: Semantics(
          button: true,
          child: InkWell(
            borderRadius: border,
            onTap: () async {
              try {
                if (await launchUrl(
                  Uri.https('t.me', '/Yosef_Apk'),
                  mode: LaunchMode.externalApplication,
                )) {
                  return;
                }
              } catch (_) {
                // מציגים הודעה אחת גם כשאין יישום מתאים לפתיחת הקישור.
              }
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('לא ניתן לפתוח את הערוץ כרגע.')),
                );
              }
            },
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 14,
                vertical: compact ? 6 : 12,
              ),
              child: Row(
                children: [
                  Image(
                    image: const AssetImage('assets/yosef_logo.webp'),
                    width: compact ? 34 : 44,
                    height: compact ? 34 : 44,
                    excludeFromSemantics: true,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'יוסף אפליקציות',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'המהדורה העברית הוכנה במלואה על ידי יוסף אפליקציות',
                          style: TextStyle(
                            color: Color(0xFFDBEAFE),
                            fontSize: 12,
                          ),
                        ),
                        if (!compact)
                          const Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              '@Yosef_Apk',
                              textDirection: TextDirection.ltr,
                              style: TextStyle(
                                color: Color(0xFF7DD3FC),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      color: Color(0xFF00AEEF),
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      child: Text(
                        'פתח',
                        style: TextStyle(color: Color(0xFF10233F)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SetupGuideButton extends StatelessWidget {
  const SetupGuideButton({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      icon: const Icon(Icons.menu_book_outlined),
      label: const Text('מדריך חיבור צעד אחר צעד'),
      onPressed:
          () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const SetupGuidePage()),
          ),
    );
  }
}
