CLASS LHC_ZR_FT08_CUSTOMERS DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR ZrFt08Customers
        RESULT result,
      Plz2City FOR DETERMINE ON MODIFY
            keys FOR ZrFt08Customers~Plz2City.

ENDCLASS.

CLASS LHC_ZR_FT08_CUSTOMERS IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.



  METHOD Plz2City.

" Read
  READ ENTITIES OF ZR_FT08_CUSTOMERS IN LOCAL MODE
    ENTITY ZrFt08Customers
    FIELDS ( Postcode )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_customers).

  LOOP AT lt_customers ASSIGNING FIELD-SYMBOL(<customer>).

" Find city for PLZ
    SELECT SINGLE City
      FROM ZI_PLZ08VH
      WHERE Postcode = @<customer>-Postcode
      INTO @DATA(lv_city).

    IF sy-subrc = 0.

" Update City
      MODIFY ENTITIES OF ZR_FT08_CUSTOMERS IN LOCAL MODE
        ENTITY ZrFt08Customers
        UPDATE FIELDS ( City )
        WITH VALUE #(
          (
            %tky = <customer>-%tky
            City = lv_city
          )
        ).

    ENDIF.

  ENDLOOP.

  ENDMETHOD.

ENDCLASS.
