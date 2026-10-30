CLASS zcl_08_house DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_08_house IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA :
      go_hous  TYPE REF TO lcl_house,
      gt_house TYPE TABLE OF REF TO lcl_house.

* Fill Tabelle mit test Daten.
   lcl_House=>z08house_fill( ).



* alle Adresse als Objekte
    SELECT
          FROM z08house
          FIELDS
          house_id,
          city,
          post_code,
          street
          INTO TABLE @DATA(gt_result_house).

    LOOP AT gt_result_house ASSIGNING FIELD-SYMBOL(<wa>).

      go_hous  = NEW lcl_house(
                        i_house_id  = <wa>-house_id
                        i_street    = <wa>-street
                        i_post_code = <wa>-post_code
                        i_city      = <wa>-city
                        ).

      APPEND  go_hous TO gt_house .

    ENDLOOP.


* alle Objekte als Out
   LOOP AT gt_house ASSIGNING FIELD-SYMBOL(<ra>).

      out->write( <ra>->get_house( ) ).

   ENDLOOP.



  ENDMETHOD.
ENDCLASS.
