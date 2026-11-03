CLASS zcl_create_nr_kunde08 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_create_nr_kunde08 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    " 1. Höchste vorhandene Kundennummer ermitteln
    SELECT MAX( kdnr )
      FROM zdb_kunde08_ln
      INTO @DATA(lv_max_kdnr).

    out->write( |Höchste KDNR in DB: { lv_max_kdnr }| ).


    " 2. Intervall vorbereiten
    DATA lt_interval TYPE cl_numberrange_intervals=>nr_interval.
    DATA ls_interval TYPE cl_numberrange_intervals=>nr_nriv_line.

    ls_interval-nrrangenr  = '01'.
    ls_interval-fromnumber = '000001'.
    ls_interval-tonumber   = '999999'.

    " aktuelle höchste Kundennummer als Nummernkreisstand
    ls_interval-nrlevel    = lv_max_kdnr.

    ls_interval-procind    = 'U'.

    APPEND ls_interval TO lt_interval.


    " 3. Nummernkreis aktualisieren
    TRY.

        cl_numberrange_intervals=>update(
          EXPORTING
            object    = 'ZKUNDE08'
            subobject = ' '
            interval  = lt_interval
          IMPORTING
            error     = DATA(lv_error)
            error_inf = DATA(ls_error)
            error_iv  = DATA(lt_error_iv)
            warning   = DATA(lv_warning)
        ).

        out->write( |Nummernkreisstand gesetzt auf: { lv_max_kdnr }| ).
        out->write( |Error: { lv_error }| ).
        out->write( |Warning: { lv_warning }| ).

      CATCH cx_number_ranges INTO DATA(lx_nr).

        out->write( lx_nr->get_text( ) ).

    ENDTRY.


    " 1. Höchste vorhandene Bestellnummer ermitteln
    SELECT MAX( bstnr )
     FROM zdb_bestel08_ln
     INTO @DATA(lv_max_bstnr).

    IF lv_max_bstnr IS INITIAL.
      lv_max_bstnr = '000000'.
    ENDIF.

    CLEAR lt_interval .
    CLEAR ls_interval .

    ls_interval-nrrangenr  = '01'.
    ls_interval-fromnumber = '000001'.
    ls_interval-tonumber   = '999999'.
    ls_interval-nrlevel    = lv_max_bstnr.

    " Wichtig: neues Intervall
    ls_interval-procind    = 'I'.

    APPEND ls_interval TO lt_interval.

    TRY.

        cl_numberrange_intervals=>create(
          EXPORTING
            object    = 'ZBESTELL08'
            subobject = ' '
            interval  = lt_interval
          IMPORTING
            error     = DATA(lv_error2)
            error_inf = DATA(ls_error2)
            error_iv  = DATA(lt_error_iv2)
            warning   = DATA(lv_warning2)
        ).

        out->write( |Max BSTNR: { lv_max_bstnr }| ).
        out->write( |Error: { lv_error }| ).
        out->write( |Warning: { lv_warning }| ).

      CATCH cx_number_ranges INTO DATA(lx_nrB).

        out->write( lx_nr->get_text( ) ).

    ENDTRY.



  ENDMETHOD.


ENDCLASS.
