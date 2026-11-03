CLASS zcl_db_kun_bestell_full DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_db_kun_bestell_full IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  "---------------------------------------
    " Kunden
    "---------------------------------------
    DATA lt_kunden TYPE STANDARD TABLE OF zdb_kunde08 WITH NON-UNIQUE KEY kdnr
                   .

    lt_kunden = VALUE #(

  (
    kdnr      = '000021'
    anrede    = 'Herr'
    name      = 'Müller'
    vorname   = 'Max'
    firma     = 'Müller GmbH'
    strasse   = 'Hauptstraße 10'
    ort       = 'Hamburg'
    land      = 'DE'
    plz       = '20095'
    telefon   = '040123456'
    email     = 'max.mueller@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000022'
    anrede    = 'Frau'
    name      = 'Schmidt'
    vorname   = 'Anna'
    firma     = 'Schmidt AG'
    strasse   = 'Bahnhofstraße 20'
    ort       = 'Berlin'
    land      = 'DE'
    plz       = '10115'
    telefon   = '030123456'
    email     = 'anna.schmidt@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000003'
    anrede    = 'Herr'
    name      = 'Schneider'
    vorname   = 'Lukas'
    firma     = 'Schneider IT GmbH'
    strasse   = 'Königstraße 15'
    ort       = 'Stuttgart'
    land      = 'DE'
    plz       = '70173'
    telefon   = '0711123456'
    email     = 'lukas.schneider@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000004'
    anrede    = 'Frau'
    name      = 'Fischer'
    vorname   = 'Laura'
    firma     = 'Fischer Consulting'
    strasse   = 'Leopoldstraße 42'
    ort       = 'München'
    land      = 'DE'
    plz       = '80802'
    telefon   = '089123456'
    email     = 'laura.fischer@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000005'
    anrede    = 'Herr'
    name      = 'Weber'
    vorname   = 'Jonas'
    firma     = 'Weber Logistik GmbH'
    strasse   = 'Rheinstraße 8'
    ort       = 'Köln'
    land      = 'DE'
    plz       = '50667'
    telefon   = '0221123456'
    email     = 'jonas.weber@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000006'
    anrede    = 'Frau'
    name      = 'Meyer'
    vorname   = 'Sophie'
    firma     = 'Meyer Design GmbH'
    strasse   = 'Marktplatz 3'
    ort       = 'Düsseldorf'
    land      = 'DE'
    plz       = '40213'
    telefon   = '0211123456'
    email     = 'sophie.meyer@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000007'
    anrede    = 'Herr'
    name      = 'Wagner'
    vorname   = 'Felix'
    firma     = 'Wagner Technik KG'
    strasse   = 'Industriestraße 25'
    ort       = 'Nürnberg'
    land      = 'DE'
    plz       = '90441'
    telefon   = '0911123456'
    email     = 'felix.wagner@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000008'
    anrede    = 'Frau'
    name      = 'Becker'
    vorname   = 'Julia'
    firma     = 'Becker Media GmbH'
    strasse   = 'Goethestraße 18'
    ort       = 'Frankfurt'
    land      = 'DE'
    plz       = '60313'
    telefon   = '069123456'
    email     = 'julia.becker@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000009'
    anrede    = 'Herr'
    name      = 'Hoffmann'
    vorname   = 'Leon'
    firma     = 'Hoffmann Bau GmbH'
    strasse   = 'Bergstraße 11'
    ort       = 'Dresden'
    land      = 'DE'
    plz       = '01067'
    telefon   = '0351123456'
    email     = 'leon.hoffmann@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000010'
    anrede    = 'Frau'
    name      = 'Schulz'
    vorname   = 'Marie'
    firma     = 'Schulz Handel GmbH'
    strasse   = 'Poststraße 6'
    ort       = 'Leipzig'
    land      = 'DE'
    plz       = '04109'
    telefon   = '0341123456'
    email     = 'marie.schulz@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000011'
    anrede    = 'Herr'
    name      = 'Koch'
    vorname   = 'Noah'
    firma     = 'Koch Software GmbH'
    strasse   = 'Am Stadtpark 14'
    ort       = 'Bremen'
    land      = 'DE'
    plz       = '28195'
    telefon   = '0421123456'
    email     = 'noah.koch@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000012'
    anrede    = 'Frau'
    name      = 'Richter'
    vorname   = 'Emma'
    firma     = 'Richter Solutions'
    strasse   = 'Gartenweg 9'
    ort       = 'Hannover'
    land      = 'DE'
    plz       = '30159'
    telefon   = '0511123456'
    email     = 'emma.richter@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000013'
    anrede    = 'Herr'
    name      = 'Klein'
    vorname   = 'Paul'
    firma     = 'Klein Automotive'
    strasse   = 'Werkstraße 31'
    ort       = 'Wolfsburg'
    land      = 'DE'
    plz       = '38440'
    telefon   = '05361123456'
    email     = 'paul.klein@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000014'
    anrede    = 'Frau'
    name      = 'Wolf'
    vorname   = 'Mia'
    firma     = 'Wolf Fashion GmbH'
    strasse   = 'Schillerstraße 12'
    ort       = 'Augsburg'
    land      = 'DE'
    plz       = '86150'
    telefon   = '0821123456'
    email     = 'mia.wolf@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000015'
    anrede    = 'Herr'
    name      = 'Schröder'
    vorname   = 'Ben'
    firma     = 'Schröder Elektro GmbH'
    strasse   = 'Nordstraße 22'
    ort       = 'Kiel'
    land      = 'DE'
    plz       = '24103'
    telefon   = '0431123456'
    email     = 'ben.schroeder@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000016'
    anrede    = 'Frau'
    name      = 'Neumann'
    vorname   = 'Lena'
    firma     = 'Neumann Pharma GmbH'
    strasse   = 'Universitätsstraße 7'
    ort       = 'Heidelberg'
    land      = 'DE'
    plz       = '69117'
    telefon   = '06221123456'
    email     = 'lena.neumann@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000017'
    anrede    = 'Herr'
    name      = 'Schwarz'
    vorname   = 'Tim'
    firma     = 'Schwarz Services GmbH'
    strasse   = 'Rathausplatz 2'
    ort       = 'Mannheim'
    land      = 'DE'
    plz       = '68159'
    telefon   = '0621123456'
    email     = 'tim.schwarz@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000018'
    anrede    = 'Frau'
    name      = 'Zimmermann'
    vorname   = 'Lea'
    firma     = 'Zimmermann Reisen'
    strasse   = 'Flughafenstraße 19'
    ort       = 'Dortmund'
    land      = 'DE'
    plz       = '44135'
    telefon   = '0231123456'
    email     = 'lea.zimmermann@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000019'
    anrede    = 'Herr'
    name      = 'Braun'
    vorname   = 'David'
    firma     = 'Braun Maschinenbau'
    strasse   = 'Hafenstraße 44'
    ort       = 'Rostock'
    land      = 'DE'
    plz       = '18055'
    telefon   = '0381123456'
    email     = 'david.braun@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

  (
    kdnr      = '000020'
    anrede    = 'Frau'
    name      = 'Krüger'
    vorname   = 'Clara'
    firma     = 'Krüger Marketing GmbH'
    strasse   = 'Seestraße 5'
    ort       = 'Potsdam'
    land      = 'DE'
    plz       = '14467'
    telefon   = '0331123456'
    email     = 'clara.krueger@example.de'
    waehrung  = 'EUR'
    sprache   = 'D'
  )

).

    MODIFY zdb_kunde08_ln FROM TABLE @lt_kunden.

    out->write(
      |{ sy-dbcnt } Kunden angelegt|
    ).


    "---------------------------------------
    " Bestellungen
    "---------------------------------------
    DATA lt_bestellungen TYPE STANDARD TABLE OF zdb_bestel08
                         .

    lt_bestellungen = VALUE #(

  (
    bstnr    = '000001'
    kdnr     = '000001'
    datum    = '20261020'
    summe    = '149.90'
    rabatt   = '5.00'
    info     = 'Erste Bestellung'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000002'
    kdnr     = '000002'
    datum    = '20261021'
    summe    = '499.00'
    rabatt   = '10.00'
    info     = 'Onlinebestellung'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000003'
    kdnr     = '000003'
    datum    = '20261022'
    summe    = '275.50'
    rabatt   = '0.00'
    info     = 'Standardbestellung'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000004'
    kdnr     = '000004'
    datum    = '20261022'
    summe    = '899.99'
    rabatt   = '15.00'
    info     = 'Großauftrag'
    status   = 'BB'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000005'
    kdnr     = '000005'
    datum    = '20261023'
    summe    = '75.40'
    rabatt   = '0.00'
    info     = 'Kleinbestellung'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000006'
    kdnr     = '000006'
    datum    = '20261023'
    summe    = '320.00'
    rabatt   = '7.50'
    info     = 'Telefonbestellung'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000007'
    kdnr     = '000007'
    datum    = '20261024'
    summe    = '1240.00'
    rabatt   = '12.00'
    info     = 'Projektauftrag'
    status   = 'BB'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000008'
    kdnr     = '000008'
    datum    = '20261024'
    summe    = '189.99'
    rabatt   = '5.00'
    info     = 'Webshop Bestellung'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000009'
    kdnr     = '000009'
    datum    = '20261025'
    summe    = '640.75'
    rabatt   = '8.00'
    info     = 'Baumaterial'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000010'
    kdnr     = '000010'
    datum    = '20261025'
    summe    = '210.00'
    rabatt   = '0.00'
    info     = 'Handelsware'
    status   = 'BA'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000011'
    kdnr     = '000011'
    datum    = '20261026'
    summe    = '990.00'
    rabatt   = '20.00'
    info     = 'Softwarepaket'
    status   = 'BB'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000012'
    kdnr     = '000012'
    datum    = '20261026'
    summe    = '135.80'
    rabatt   = '2.50'
    info     = 'Serviceauftrag'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000013'
    kdnr     = '000013'
    datum    = '20261027'
    summe    = '2450.00'
    rabatt   = '25.00'
    info     = 'Fahrzeugteile'
    status   = 'BB'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000014'
    kdnr     = '000014'
    datum    = '20261027'
    summe    = '450.60'
    rabatt   = '10.00'
    info     = 'Modeartikel'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000015'
    kdnr     = '000015'
    datum    = '20261028'
    summe    = '780.00'
    rabatt   = '5.00'
    info     = 'Elektromaterial'
    status   = 'BA'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000016'
    kdnr     = '000016'
    datum    = '20261028'
    summe    = '315.25'
    rabatt   = '3.00'
    info     = 'Pharmaartikel'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000017'
    kdnr     = '000017'
    datum    = '20261029'
    summe    = '560.00'
    rabatt   = '6.50'
    info     = 'Dienstleistung'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000018'
    kdnr     = '000018'
    datum    = '20261029'
    summe    = '1299.00'
    rabatt   = '15.00'
    info     = 'Reisebuchung'
    status   = 'BB'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000019'
    kdnr     = '000019'
    datum    = '20261030'
    summe    = '1840.50'
    rabatt   = '18.00'
    info     = 'Maschinenbauteile'
    status   = 'BO'
    waehrung = 'EUR'
  )

  (
    bstnr    = '000020'
    kdnr     = '000020'
    datum    = '20261030'
    summe    = '225.00'
    rabatt   = '4.00'
    info     = 'Marketingmaterial'
    status   = 'BA'
    waehrung = 'EUR'
  )

).

    MODIFY zdb_bestel08_ln FROM TABLE @lt_bestellungen.

    out->write(
      |{ sy-dbcnt } Bestellungen angelegt|
    ).




  ENDMETHOD.
ENDCLASS.
