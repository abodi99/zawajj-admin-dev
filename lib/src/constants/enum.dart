// ignore_for_file: constant_identifier_names

import 'package:get/get.dart';

enum Gender { male, female }

extension GenderExtension on Gender {
  String get translated {
    return toString().split('.').last.tr;
  }
}

enum MaritalStatus { Single, Divorced, Widowed }

extension MaritalStatusExtension on MaritalStatus {
  String translated(Gender gender) {
    return getGenderSpecificTranslation(
        gender, toString().split('.').last.toLowerCase());
  }
}

String getGenderSpecificTranslation(Gender gender, String key) {
  switch (gender) {
    case Gender.male:
      return '${key}_male'.tr;
    case Gender.female:
      return '${key}_female'.tr;
  }
}

enum SwedishCounties {
  Aland,
  Blekinge,
  Dalarnas,
  Gavleborg,
  Gotland,
  Halland,
  JamtlandHarjedalen,
  Jonkoping,
  Kalmar,
  Kronoberg,
  Norrbotten,
  Orebro,
  Ostergotland,
  Skane,
  Sodermanland,
  Stockholm,
  Uppsala,
  Varmland,
  Vasterbotten,
  Vasternorrland,
  Vastmanland,
  VastraGotaland,
  OutOfSweden
}

extension SwedishCountiesExtension on SwedishCounties {
  String get translated {
    return toString().split('.').last.tr;
  }
}

enum Hijab { yes, no, NA }

extension HijabExtension on Hijab {
  String get translated {
    return toString().split('.').last.tr;
  }
}

enum Religion { Sunni, Shia }

extension ReligionExtension on Religion {
  String get translated {
    return toString().split('.').last.tr;
  }
}

enum Education {
  PrimarySchool,
  SecondarySchool,
  HigherSecondary,
  Bachelor,
  VocationalCollege,
  Master,
  Doctorate,
  IslamicStudies,
  NoFormalEducation
}

extension EducationExtension on Education {
  String get translated {
    return toString().split('.').last.tr;
  }
}

enum UserLevel { admin, member, guest, bot }

extension UserLevelExtension on UserLevel {
  String get translated {
    return toString().split('.').last.tr;
  }
}

enum UserStatus { disabled, active }

extension UserStatusExtension on UserStatus {
  String get translated {
    return toString().split('.').last.tr;
  }
}

enum LikeStatus { pending, accepted, rejected, disabled, liked }

extension LikeStatusExtension on LikeStatus {
  String get translated {
    return toString().split('.').last.tr;
  }

  static LikeStatus fromMap(String value) {
    return LikeStatus.values
        .firstWhere((e) => e.toString().split('.').last == value);
  }
}

enum MatchStatus { pending, booked, accepted, ended }

extension MatchStatusExtension on MatchStatus {
  String get translated {
    return toString().split('.').last.tr;
  }

  static MatchStatus fromMap(String value) {
    return MatchStatus.values
        .firstWhere((e) => e.toString().split('.').last == value);
  }
}

enum Language {
  afrikaans,
  albanian,
  amharic,
  arabic,
  armenian,
  assamese,
  azerbaijani,
  basque,
  belarusian,
  bengali,
  bhojpuri,
  bosnian,
  brazilianPortuguese,
  bulgarian,
  burmese,
  cantonese,
  catalan,
  cebuano,
  chechen,
  chinese,
  croatian,
  czech,
  dari,
  danish,
  dinka,
  dutch,
  english,
  estonian,
  farsi,
  finnish,
  flemish,
  french,
  fula,
  galician,
  georgian,
  german,
  greek,
  gujarati,
  haitianCreole,
  hausa,
  hebrew,
  hindi,
  hiligaynon,
  hmong,
  hungarian,
  icelandic,
  igbo,
  ilokano,
  indonesian,
  irish,
  italian,
  japanese,
  javanese,
  kannada,
  kazakh,
  khmer,
  kirundi,
  korean,
  kurdish,
  lao,
  latin,
  latvian,
  lithuanian,
  luxembourgish,
  macedonian,
  madurese,
  maithili,
  malagasy,
  malay,
  malayalam,
  maltese,
  mandarin,
  marathi,
  mongolian,
  nepali,
  norwegian,
  odia,
  oromo,
  pashto,
  persian,
  polish,
  portuguese,
  punjabi,
  quechua,
  romanian,
  russian,
  sardinian,
  serbian,
  serboCroatian,
  sindhi,
  sinhala,
  slovak,
  slovene,
  somali,
  spanish,
  sundanese,
  swahili,
  swedish,
  tagalog,
  tahitian,
  tamil,
  tatar,
  telugu,
  thai,
  tibetan,
  turkish,
  ukrainian,
  urdu,
  uyghur,
  uzbek,
  vietnamese,
  welsh,
  wolof,
  wu,
  xhosa,
  yiddish,
  yoruba,
  zulu,
}

extension LanguageExtension on Language {
  String get translated {
    return toString().split('.').last.tr;
  }
}

enum Origin {
  Andorra,
  UnitedArabEmirates,
  Afghanistan,
  AntiguaAndBarbuda,
  Anguilla,
  Albania,
  Armenia,
  Angola,
  Antarctica,
  Argentina,
  AmericanSamoa,
  Austria,
  Australia,
  Aruba,
  AlandIslands,
  Azerbaijan,
  BosniaAndHerzegovina,
  Barbados,
  Bangladesh,
  Belgium,
  BurkinaFaso,
  Bulgaria,
  Bahrain,
  Burundi,
  Benin,
  SaintBarthelemy,
  Bermuda,
  BruneiDarussalam,
  Bolivia,
  Brazil,
  Bahamas,
  Bhutan,
  BouvetIsland,
  Botswana,
  Belarus,
  Belize,
  Canada,
  CocosKeelingIslands,
  Congo,
  CentralAfricanRepublic,
  Switzerland,
  CoteDIvoire,
  CookIslands,
  Chile,
  Cameroon,
  China,
  Colombia,
  CostaRica,
  Cuba,
  CapeVerde,
  Curacao,
  ChristmasIsland,
  Cyprus,
  CzechRepublic,
  Germany,
  Djibouti,
  Denmark,
  Dominica,
  DominicanRepublic,
  Algeria,
  Ecuador,
  Estonia,
  Egypt,
  Eritrea,
  Spain,
  Ethiopia,
  Finland,
  Fiji,
  Micronesia,
  FaroeIslands,
  France,
  Gabon,
  UnitedKingdom,
  Grenada,
  Georgia,
  Guernsey,
  Ghana,
  Gibraltar,
  Greenland,
  Gambia,
  Guinea,
  Greece,
  SouthGeorgia,
  Guatemala,
  Guam,
  GuineaBissau,
  Guyana,
  HongKong,
  Honduras,
  Croatia,
  Haiti,
  Hungary,
  Indonesia,
  Ireland,
  IsleOfMan,
  India,
  Iraq,
  Iran,
  Iceland,
  Italy,
  Jersey,
  Jamaica,
  Jordan,
  Japan,
  Kenya,
  Kyrgyzstan,
  Cambodia,
  Kiribati,
  Comoros,
  SaintKittsAndNevis,
  NorthKorea,
  SouthKorea,
  Kuwait,
  CaymanIslands,
  Kazakhstan,
  Lebanon,
  SaintLucia,
  Liechtenstein,
  SriLanka,
  Liberia,
  Lesotho,
  Lithuania,
  Luxembourg,
  Latvia,
  Libya,
  Morocco,
  Monaco,
  Moldova,
  Montenegro,
  SaintMartin,
  Madagascar,
  MarshallIslands,
  Macedonia,
  Mali,
  Myanmar,
  Mongolia,
  Macao,
  Martinique,
  Mauritania,
  Montserrat,
  Malta,
  Mauritius,
  Maldives,
  Malawi,
  Mexico,
  Malaysia,
  Mozambique,
  Namibia,
  NewCaledonia,
  Niger,
  NorfolkIsland,
  Nigeria,
  Nicaragua,
  Netherlands,
  Norway,
  Nepal,
  Nauru,
  Niue,
  NewZealand,
  Oman,
  Panama,
  Peru,
  Philippines,
  Pakistan,
  Poland,
  Pitcairn,
  Palestine,
  Portugal,
  Palau,
  Paraguay,
  Qatar,
  Reunion,
  Romania,
  Serbia,
  Russia,
  Rwanda,
  SaudiArabia,
  SolomonIslands,
  Seychelles,
  Sudan,
  Sweden,
  Singapore,
  Slovenia,
  Slovakia,
  SierraLeone,
  SanMarino,
  Senegal,
  Somalia,
  Suriname,
  SouthSudan,
  SaoTomeAndPrincipe,
  ElSalvador,
  SintMaarten,
  Syria,
  Swaziland,
  TurksAndCaicosIslands,
  Chad,
  FrenchSouthernTerritories,
  Thailand,
  Tajikistan,
  TimorLeste,
  Turkmenistan,
  Tunisia,
  Tonga,
  Turkey,
  Tuvalu,
  Taiwan,
  Tanzania,
  Ukraine,
  Uganda,
  UnitedStates,
  Uruguay,
  Uzbekistan,
  VaticanCity,
  Venezuela,
  VietNam,
  Vanuatu,
  Samoa,
  Yemen,
  Mayotte,
  SouthAfrica,
  Zambia,
  Zimbabwe
}

extension CountryExtension on Origin {
  String get translated {
    return toString().split('.').last.tr;
  }
}
