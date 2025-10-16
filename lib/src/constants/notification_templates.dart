class NotificationTemplate {
  final String name;
  final String subject;
  final String content;

  const NotificationTemplate({
    required this.name,
    required this.subject,
    required this.content,
  });
}

class NotificationTemplates {
  static const List<NotificationTemplate> templates = [
    NotificationTemplate(
      name: 'Initial Match - Swedish',
      subject: 'Match via Zawajj',
      content: '''Assalamu alaikum,
Grattis till en match via Zawajj! Må Allah välsigna denna resa.

För att gå vidare:

Swisha 300 SEK
Swisha till: 123 411 14 72 (Familjerådgivning Förening)
Bekräfta betalning
Skicka en skärmdump av din betalning till: info@zawajj.se

Om någon avböjer
Om någon tackar nej efter betalning får den personen tillbaka sina pengar, och den som avböjer blockeras från appen.

Nästa steg
När båda har betalat bokas ett online-möte med vår Imam för vidare samtal enligt islamiska riktlinjer.

Vi ber dig vänligen att genomföra betalningen inom en vecka från det att du mottagit matchmailet från oss. Om betalningen uteblir kan ditt konto komma att tillfälligt pausas i appen.

Har du frågor? Hör gärna av dig!

Må Allah underlätta för dig.

Vänliga hälsningar,
Zawajj''',
    ),
    NotificationTemplate(
      name: 'Meeting Confirmation - Swedish',
      subject: 'Bekräftelse av mötestid',
      content: '''Salam Alaikum,

Vi vill meddela att tiden för ert möte nu är bekräftad:

Datum: {date}
Tid: {time}
Plats: Online via Zoom
Länk till mötet:
https://us02web.zoom.us/j/88334026342?pwd=Q7bofuKAQvdc9je8jzaKbE0OOn7jaJ.1

Inför mötet ber vi er tänka på följande:

• Förbered gärna frågor som ni tycker är viktiga att diskutera med den andra parten.
• Säkerställ att kamera och ljud fungerar som de ska inför mötet.
• Sheikhen Tarek Housain kommer att leda mötet, ställa frågor och diskutera med er båda för att skapa en trygg och respektfull atmosfär.

Om ni har några frågor eller behöver stöd inför mötet, tveka inte att höra av er till oss.

Vi ber Allah om välsignelse och framgång för er båda.

Vänliga hälsningar,
Zawajj-teamet''',
    ),
    NotificationTemplate(
      name: 'Proceed After Meeting - Swedish',
      subject: 'Fortsatt matchning',
      content: '''Salam Alaikum,

Vi är glada att meddela att båda parter har valt att fortsätta matchningsprocessen. För att underlätta er vidare kontakt delar vi nu era kontaktuppgifter:

Person 1
Namn: {name1}
Telefon: {phone1}
E-post: {email1}

Person 2
Namn: {name2}
Telefon: {phone2}
E-post: {email2}

Ni kan nu själva ta kontakt med varandra via ovanstående uppgifter.

Vi ber Allah om välsignelse och framgång för er båda på denna resa. Observera att matchningsprocessen hos oss nu avslutas och era konton kommer att raderas. Om ni har några frågor eller behöver vidare stöd är ni alltid välkomna att kontakta oss.

Må Allah underlätta och välsigna ert fortsatta steg.

Vänliga hälsningar,
Zawajj-teamet''',
    ),
    NotificationTemplate(
      name: 'End After Meeting - Swedish',
      subject: 'Avslutad matchning',
      content: '''Salam Alaikum,

En av parterna har valt att inte gå vidare i matchningsprocessen. Processen kommer därför att avslutas utan vidare åtgärd. Du är varmt välkommen att fortsätta söka efter en ny match i appen.

Tack för din förståelse.

Vänliga hälsningar,
Zawajj''',
    )
  ];
}
