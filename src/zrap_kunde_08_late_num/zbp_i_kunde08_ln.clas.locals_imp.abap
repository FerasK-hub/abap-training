CLASS lhc_zi_kunde08_ln DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS validateEmail FOR VALIDATE ON SAVE
       keys FOR zi_kunde08_ln~validateEmail.
    METHODS setLanguageByCountry FOR DETERMINE ON MODIFY
       keys FOR zi_kunde08_ln~setLanguageByCountry.
    METHODS Sperren FOR MODIFY
       keys FOR ACTION zi_kunde08_ln~Sperren RESULT result.
    METHODS Stornieren FOR MODIFY
       keys FOR ACTION zi_bestellung08_ln~Stornieren RESULT result.

ENDCLASS.

CLASS lhc_zi_kunde08_ln IMPLEMENTATION.

  METHOD validateEmail.

    READ ENTITIES OF zi_kunde08_ln IN LOCAL MODE
      ENTITY zi_kunde08_ln
        FIELDS ( Email )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_kunden).

    LOOP AT lt_kunden INTO DATA(ls_kunde).

      IF ls_kunde-Email IS NOT INITIAL
         AND ls_kunde-Email NP '*@*.*'.

        APPEND VALUE #(
          %tky = ls_kunde-%tky
        ) TO failed-zi_kunde08_ln.

        APPEND VALUE #(
          %tky = ls_kunde-%tky
   %state_area = 'VALIDATE_EMAIL'   "sonst popup

          %msg = new_message_with_text(
            severity = if_abap_behv_message=>severity-error
            text     = 'Bitte geben Sie eine gültige E-Mail-Adresse ein.'
          )

          %element-Email = if_abap_behv=>mk-on

        ) TO reported-zi_kunde08_ln.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  METHOD setLanguageByCountry.


    READ ENTITIES OF zi_kunde08_ln IN LOCAL MODE
      ENTITY zi_kunde08_ln
        FIELDS ( Land )
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_kunden).

    LOOP AT lt_kunden INTO DATA(ls_kunde).

      READ ENTITIES OF zi_kunde08_ln IN LOCAL MODE
          ENTITY zi_kunde08_ln
            FIELDS ( Land )
            WITH CORRESPONDING #( keys )
          RESULT lt_kunden.

      LOOP AT lt_kunden INTO ls_kunde.

        DATA lv_sprache LIKE ls_kunde-Sprache.

        CASE ls_kunde-Land.

          WHEN 'DE'.
            lv_sprache = 'D'.

          WHEN 'AT'.
            lv_sprache = 'D'.

          WHEN 'CH'.
            lv_sprache = 'D'.

          WHEN 'FR'.
            lv_sprache = 'F'.

          WHEN 'IT'.
            lv_sprache = 'I'.

          WHEN OTHERS.
            CLEAR lv_sprache.

        ENDCASE.

        MODIFY ENTITIES OF zi_kunde08_ln IN LOCAL MODE
          ENTITY zi_kunde08_ln
            UPDATE FIELDS ( Sprache )
            WITH VALUE #(
              (
                %tky    = ls_kunde-%tky
                Sprache = lv_sprache
              )
            ).

      ENDLOOP.

    ENDLOOP.


  ENDMETHOD.

  METHOD Sperren.

    MODIFY ENTITIES OF zi_kunde08_ln IN LOCAL MODE
      ENTITY zi_kunde08_ln
        UPDATE FIELDS ( Sperre )
        WITH VALUE #(
          FOR key IN keys
          (
            %tky   = key-%tky
            Sperre = 'X'
          )
        ).

    READ ENTITIES OF zi_kunde08_ln IN LOCAL MODE
      ENTITY zi_kunde08_ln
        ALL FIELDS
        WITH CORRESPONDING #( keys )
      RESULT DATA(lt_kunden).

    result = VALUE #(
      FOR ls_kunde IN lt_kunden
      (
        %tky   = ls_kunde-%tky
        %param = ls_kunde
      )
    ).

  ENDMETHOD.

  METHOD Stornieren.



      " Status der ausgewählten Bestellung ändern
      MODIFY ENTITIES OF zi_kunde08_ln IN LOCAL MODE
        ENTITY zi_bestellung08_ln
          UPDATE FIELDS ( Status )
          WITH VALUE #(
            FOR key IN keys
            (
              %tky   = key-%tky
              Status = 'ST'
            )
          ).

      " Aktualisierte Bestellung lesen
      READ ENTITIES OF zi_kunde08_ln IN LOCAL MODE
        ENTITY zi_bestellung08_ln
          ALL FIELDS
          WITH CORRESPONDING #( keys )
        RESULT DATA(lt_bestellungen).

      " Action-Ergebnis zurückgeben
      result = VALUE #(
        FOR ls_bestellung IN lt_bestellungen
        (
          %tky   = ls_bestellung-%tky
          %param = CORRESPONDING #( ls_bestellung )
        )
      ).



  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_KUNDE08_LN DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS adjust_numbers REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_KUNDE08_LN IMPLEMENTATION.

  METHOD adjust_numbers.

    "-----------------------------------
    " Kunde nummerieren
    "-----------------------------------
    LOOP AT mapped-zi_kunde08_ln
         ASSIGNING FIELD-SYMBOL(<kunde>).

      TRY.

          cl_numberrange_runtime=>number_get(
            EXPORTING
              nr_range_nr = '01'
              object      = 'ZKUNDE08'
            IMPORTING
              number      = DATA(lv_number)
          ).

          DATA(lv_number_int) = CONV i( lv_number ).

          <kunde>-KundenNr =
            |{ lv_number_int WIDTH = 6 ALIGN = RIGHT PAD = '0' }|.

        CATCH cx_number_ranges INTO DATA(lx_number_range).

          RAISE SHORTDUMP lx_number_range.

      ENDTRY.

    ENDLOOP.

    "-----------------------------------
    " Bestellung nummerieren
    "-----------------------------------
    LOOP AT mapped-zi_bestellung08_ln
         ASSIGNING FIELD-SYMBOL(<bestellung>).

      TRY.

          cl_numberrange_runtime=>number_get(
            EXPORTING
              nr_range_nr = '01'
              object      = 'ZBESTELL08'
            IMPORTING
              number      = DATA(lv_bstnr)
          ).

          DATA(lv_bstnr_int) = CONV i( lv_bstnr ).

          <bestellung>-Bstnr =
            |{ lv_bstnr_int WIDTH = 6 ALIGN = RIGHT PAD = '0' }|.

        CATCH cx_number_ranges INTO DATA(lx_number_rangeB).

          RAISE SHORTDUMP lx_number_range.

      ENDTRY.


    ENDLOOP.




  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
