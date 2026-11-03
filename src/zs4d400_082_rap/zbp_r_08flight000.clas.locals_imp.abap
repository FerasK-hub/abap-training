CLASS LHC_ZR_08FLIGHT000 DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR Zr08flight000
        RESULT result,
      validatePrice FOR VALIDATE ON SAVE
            keys FOR Zr08flight000~validatePrice.
ENDCLASS.

CLASS LHC_ZR_08FLIGHT000 IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.

  METHOD validatePrice.

    DATA ls_failed_record   LIKE LINE OF failed-zr08flight000.
    DATA ls_reported_record LIKE LINE OF reported-zr08flight000.

    READ ENTITIES OF ZR_08FLIGHT000 IN LOCAL MODE
      ENTITY Zr08flight000
        FIELDS ( Price )
        WITH CORRESPONDING #( keys )
        RESULT DATA(flights).

    LOOP AT flights INTO DATA(flight).
      IF flight-price <= 0.

        ls_failed_record-%tky = flight-%tky.
        APPEND ls_failed_record TO failed-zr08flight000.


        ls_reported_record-%tky = flight-%tky.
        ls_reported_record-%element-price = if_abap_behv=>mk-on .
        ls_reported_record-%msg =
           new_message(
             id       = '/LRN/S4D400'
             number   = '101'
             severity = ms-error
           ).
        APPEND ls_reported_record TO reported-zr08flight000.

      ENDIF.
    ENDLOOP.



  ENDMETHOD.

ENDCLASS.
