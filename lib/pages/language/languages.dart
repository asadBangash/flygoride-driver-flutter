import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_driver/pages/login/login.dart';
import '../../functions/functions.dart';
import '../../styles/styles.dart';
import '../../translation/translation.dart';
import '../../widgets/widgets.dart';
import '../login/landingpage.dart';

class Languages extends StatefulWidget {
  const Languages({super.key});

  @override
  State<Languages> createState() => _LanguagesState();
}

class _LanguagesState extends State<Languages> {
  static const Color _brandYellow = Color(0xffFFCC00);
  static const Color _brandCharcoal = Color(0xff303030);

  @override
  void initState() {
    choosenLanguage = 'en';
    languageDirection = 'ltr';
    super.initState();
  }

  navigate() {
    if (ownermodule == '1') {
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context) => const LandingPage()));
      });
    } else {
      ischeckownerordriver = 'driver';
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => const Login()));
      });
    }
  }

  String _langTitle(String code) {
    return languagesCode.firstWhere((e) => e['code'] == code)['name'].toString();
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    final padTop = MediaQuery.of(context).padding.top;

    return Material(
      child: Directionality(
        textDirection:
            (languageDirection == 'rtl') ? TextDirection.rtl : TextDirection.ltr,
        child: Container(
          color: _brandYellow,
          height: media.height,
          width: media.width,
          child: Column(
            children: [
              Container(
                width: media.width,
                padding: EdgeInsets.fromLTRB(
                    media.width * 0.05, padTop + 12, media.width * 0.05, 20),
                decoration: const BoxDecoration(
                  color: _brandCharcoal,
                  borderRadius:
                      BorderRadius.vertical(bottom: Radius.circular(28)),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x33000000),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: media.width * 0.22,
                      child: Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      languages['en']['text_choose_language'].toString(),
                      style: GoogleFonts.notoSans(
                        fontSize: media.width * eighteen,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: media.width * 0.06,
                      vertical: media.width * 0.05),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(media.width * 0.03),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListView.builder(
                      padding: EdgeInsets.symmetric(
                          vertical: media.width * 0.02,
                          horizontal: media.width * 0.03),
                      itemCount: flygorideLanguageCodes.length,
                      itemBuilder: (context, index) {
                        final code = flygorideLanguageCodes[index];
                        final selected = choosenLanguage == code;
                        return InkWell(
                          onTap: () {
                            setState(() {
                              choosenLanguage = code;
                              languageDirection =
                                  (code == 'ur' || code == 'ps') ? 'rtl' : 'ltr';
                            });
                          },
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: media.width * 0.03,
                                horizontal: media.width * 0.02),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    _langTitle(code),
                                    style: GoogleFonts.notoSans(
                                      fontSize: media.width * sixteen,
                                      fontWeight: FontWeight.w600,
                                      color: _brandCharcoal,
                                    ),
                                  ),
                                ),
                                Container(
                                  height: media.width * 0.055,
                                  width: media.width * 0.055,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: _brandCharcoal, width: 1.4),
                                  ),
                                  alignment: Alignment.center,
                                  child: selected
                                      ? Container(
                                          height: media.width * 0.035,
                                          width: media.width * 0.035,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: _brandCharcoal,
                                          ),
                                        )
                                      : null,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              if (choosenLanguage != '')
                Padding(
                  padding: EdgeInsets.only(
                      left: media.width * 0.05,
                      right: media.width * 0.05,
                      bottom: media.width * 0.06),
                  child: Button(
                    onTap: () async {
                      await getlangid();
                      pref.setString('languageDirection', languageDirection);
                      pref.setString('choosenLanguage', choosenLanguage);
                      navigate();
                    },
                    text: languages[choosenLanguage]['text_confirm'],
                    color: Colors.black,
                    textcolor: _brandYellow,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
