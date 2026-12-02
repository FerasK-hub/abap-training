CLASS zcl_tab_fill_cb DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_tab_fill_cb IMPLEMENTATION.

METHOD if_oo_adt_classrun~main.

  DATA timestamp TYPE abp_locinst_lastchange_tstmpl.

  GET TIME STAMP FIELD timestamp.

  "--------------------------------------------------
  " 1. Fuenf Beispielkunden
  "--------------------------------------------------

  DATA customers TYPE STANDARD TABLE OF z08_customer
                 WITH EMPTY KEY.

  customers = VALUE #(

    ( client = sy-mandt
      customer_uuid = '11111111111141118111111111111101'
      name = 'Anna Beispiel'
      email = 'anna.beispiel@example.com'
      local_last_changed_at = timestamp )

    ( client = sy-mandt
      customer_uuid = '11111111111141118111111111111102'
      name = 'Ben Muster'
      email = 'ben.muster@example.com'
      local_last_changed_at = timestamp )

    ( client = sy-mandt
      customer_uuid = '11111111111141118111111111111103'
      name = 'Clara Demo'
      email = 'clara.demo@example.com'
      local_last_changed_at = timestamp )

    ( client = sy-mandt
      customer_uuid = '11111111111141118111111111111104'
      name = 'David Test'
      email = 'david.test@example.com'
      local_last_changed_at = timestamp )

    ( client = sy-mandt
      customer_uuid = '11111111111141118111111111111105'
      name = 'Emma Beispiel'
      email = 'emma.beispiel@example.com'
      local_last_changed_at = timestamp )

  ).

  LOOP AT customers ASSIGNING FIELD-SYMBOL(<customer>).

    <customer>-created_by      = sy-uname.
    <customer>-created_at      = timestamp.
    <customer>-last_changed_by = sy-uname.
    <customer>-last_changed_at = timestamp.

  ENDLOOP.


  "--------------------------------------------------
  " 2. Eine Bestellung pro Kunde vorbereiten
  "--------------------------------------------------

  DATA bestellungen TYPE STANDARD TABLE OF z08_bestel08
                    WITH EMPTY KEY.

  bestellungen = VALUE #(

    " Bestellung fuer Anna
    ( client        = sy-mandt
      bstnr         = '22222222222242228222222222222201'
      customer_uuid = customers[ 1 ]-customer_uuid
      datum         = sy-datum
      summe         = '129.90'
      rabatt        = '5.00'
      info          = 'Laptop-Zubehoer'
      status        = 'NE'
      waehrung      = 'EUR' )

    " Bestellung fuer Ben
    ( client        = sy-mandt
      bstnr         = '22222222222242228222222222222202'
      customer_uuid = customers[ 2 ]-customer_uuid
      datum         = sy-datum
      summe         = '249.50'
      rabatt        = '10.00'
      info          = 'Monitor bestellt'
      status        = 'BE'
      waehrung      = 'EUR' )

    " Bestellung fuer Clara
    ( client        = sy-mandt
      bstnr         = '22222222222242228222222222222203'
      customer_uuid = customers[ 3 ]-customer_uuid
      datum         = sy-datum
      summe         = '79.00'
      rabatt        = '0.00'
      info          = 'Tastatur bestellt'
      status        = 'NE'
      waehrung      = 'EUR' )

    " Bestellung fuer David
    ( client        = sy-mandt
      bstnr         = '22222222222242228222222222222204'
      customer_uuid = customers[ 4 ]-customer_uuid
      datum         = sy-datum
      summe         = '540.00'
      rabatt        = '15.00'
      info          = 'Buerostuhl bestellt'
      status        = 'AB'
      waehrung      = 'EUR' )

    " Bestellung fuer Emma
    ( client        = sy-mandt
      bstnr         = '22222222222242228222222222222205'
      customer_uuid = customers[ 5 ]-customer_uuid
      datum         = sy-datum
      summe         = '33.25'
      rabatt        = '2.50'
      info          = 'USB-Kabel bestellt'
      status        = 'NE'
      waehrung      = 'EUR' )

  ).


  "--------------------------------------------------
  " 3. Administrative Felder fuellen
  "--------------------------------------------------

  LOOP AT bestellungen
    ASSIGNING FIELD-SYMBOL(<bestellung>).

    <bestellung>-created_by            = sy-uname.
    <bestellung>-created_at            = timestamp.

    <bestellung>-last_changed_by       = sy-uname.
    <bestellung>-last_changed_at       = timestamp.

    <bestellung>-local_last_changed_at = timestamp.

  ENDLOOP.


  "--------------------------------------------------
  " 4. Kunden und Bestellungen gemeinsam speichern
  "--------------------------------------------------

  TRY.

      MODIFY z08_customer
        FROM TABLE @customers.

      MODIFY z08_bestel08
        FROM TABLE @bestellungen.

      COMMIT WORK.

    CATCH cx_sy_open_sql_db INTO DATA(error).

      ROLLBACK WORK.

      out->write( error->get_text( ) ).

      RETURN.

  ENDTRY.


  "--------------------------------------------------
  " 5. Gespeicherte Kunden anzeigen
  "--------------------------------------------------

  DATA customer_keys TYPE RANGE OF sysuuid_x16.

  customer_keys = VALUE #(
    FOR customer IN customers
    (
      sign   = 'I'
      option = 'EQ'
      low    = customer-customer_uuid
    )
  ).

  SELECT FROM z08_customer
    FIELDS customer_uuid,
           name,
           email,
           local_last_changed_at
    WHERE customer_uuid IN @customer_keys
    ORDER BY name
    INTO TABLE @DATA(saved_customers).

  out->write(
    |{ lines( saved_customers ) } Beispielkunden gespeichert.|
  ).

  out->write( saved_customers ).


  "--------------------------------------------------
  " 6. Gespeicherte Bestellungen anzeigen
  "--------------------------------------------------

  SELECT FROM z08_bestel08
    FIELDS bstnr,
           customer_uuid,
           datum,
           summe,
           rabatt,
           info,
           status,
           waehrung
    WHERE customer_uuid IN @customer_keys
    ORDER BY customer_uuid, bstnr
    INTO TABLE @DATA(saved_orders).

  out->write(
    |{ lines( saved_orders ) } Bestellungen gefunden.|
  ).

  out->write( saved_orders ).

ENDMETHOD.

ENDCLASS.

