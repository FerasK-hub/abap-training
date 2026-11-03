CLASS zcl_cumstomer08_fill DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_cumstomer08_fill IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



    DATA lt_customers TYPE STANDARD TABLE OF zft08_customers WITH EMPTY KEY.

    lt_customers = VALUE #(
      ( customerid = '000001'
        salutation = 'Herr'
        last_name  = 'Müller'
        first_name = 'Max'
        street     = 'Hauptstraße 10'
        city       = 'Bremen'
        country    = 'DE'
        postcode   = '28195' )

      ( customerid = '000002'
        salutation = 'Frau'
        last_name  = 'Schmidt'
        first_name = 'Anna'
        street     = 'Bahnhofstraße 25'
        city       = 'Hamburg'
        country    = 'DE'
        postcode   = '20095' )

      ( customerid = '000003'
        salutation = 'Herr'
        last_name  = 'Weber'
        first_name = 'Thomas'
        street     = 'Berliner Allee 8'
        city       = 'Berlin'
        country    = 'DE'
        postcode   = '10115' )

      ( customerid = '000004'
        salutation = 'Frau'
        last_name  = 'Fischer'
        first_name = 'Laura'
        street     = 'Königstraße 15'
        city       = 'München'
        country    = 'DE'
        postcode   = '80331' )

      ( customerid = '000005'
        salutation = 'Herr'
        last_name  = 'Wagner'
        first_name = 'Daniel'
        street     = 'Marktplatz 3'
        city       = 'Köln'
        country    = 'DE'
        postcode   = '50667' )
    ).

    MODIFY zft08_customers FROM TABLE @lt_customers.

    out->write( |{ sy-dbcnt } Datensätze wurden eingefügt/aktualisiert.| ).



    "**********


    DATA lt_zdb_plz08_vh TYPE STANDARD TABLE OF zdb_plz08_vh WITH EMPTY KEY.

    lt_zdb_plz08_vh = VALUE #(

      ( postcode = '10115'
        city     = 'Berlin'
        country  =  'DE' )

      ( postcode = '20095'
        city     = 'Hamburg'
          country  =  'DE' )

      ( postcode = '80331'
        city     = 'Munich'
          country  =  'DE' )

      ( postcode = '50667'
        city     = 'Cologne'
          country  =  'DE' )

      ( postcode = '28195'
        city     = 'Bremen'
          country  =  'DE' )


( postcode = '1010'
    city     = 'Wien'
      country  =  'AT' )

  ( postcode = '5020'
    city     = 'Salzburg'
    country  =  'AT' )

  ( postcode = '6020'
    city     = 'Innsbruck'
    country  =  'AT' )


    ( postcode = '8001'
    city     = 'Zürich'
    country  =  'CH' )

  ( postcode = '3001'
    city     = 'Bern'
     country  =  'CH' )

  ( postcode = '4001'
    city     = 'Basel'
     country  =  'CH' )


    ( postcode = '75001'
    city     = 'Paris'
     country  =  'FR' )

  ( postcode = '69001'
    city     = 'Lyon'
     country  =  'FR' )

  ( postcode = '13001'
    city     = 'Marseille'
     country  =  'FR' )


    ( postcode = '1012'
    city     = 'Amsterdam'
     country  =  'NL'  )

  ( postcode = '3011'
    city     = 'Rotterdam'
    country  =  'NL'   )

  ( postcode = '2511'
    city     = 'Den Haag'
    country  =  'NL'  )

    ).

    MODIFY zdb_plz08_vh FROM TABLE @lt_zdb_plz08_vh.


    out->write( |{ sy-dbcnt } Datensätze wurden eingefügt/aktualisiert.| ).

    "**********

    DATA lt_zdb_country08 TYPE STANDARD TABLE OF zdb_country08 WITH EMPTY KEY.

    lt_zdb_country08 = VALUE #(

  ( country     = 'DE'
    countryname = 'Germany' )

  ( country     = 'AT'
    countryname = 'Austria' )

  ( country     = 'CH'
    countryname = 'Switzerland' )

  ( country     = 'FR'
    countryname = 'France' )

  ( country     = 'NL'
    countryname = 'Netherlands' )


   ).

    MODIFY zdb_country08 FROM TABLE @lt_zdb_country08.

    out->write( |{ sy-dbcnt } Datensätze wurden eingefügt/aktualisiert.| ).



  ENDMETHOD.
ENDCLASS.
