CLASS lcl_House DEFINITION CREATE PUBLIC.

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        i_house_id  TYPE  numc4
        i_street    TYPE /dmo/street
        i_post_code TYPE /dmo/postal_code
        i_city      TYPE /dmo/city.

    METHODS get_house
      RETURNING
        VALUE(ls_house) TYPE z08house.


    CLASS-METHODS z08house_Fill.


  PROTECTED SECTION.

  PRIVATE SECTION.
    DATA :
      house_id  TYPE  c LENGTH 4,
      street    TYPE /dmo/street,
      post_code TYPE /dmo/postal_code,
      city      TYPE /dmo/city.

ENDCLASS.

CLASS lcl_House IMPLEMENTATION.

  METHOD constructor.

    me->house_id  = i_house_id.
    me->street    = i_street.
    me->post_code = i_post_code.
    me->city      = i_city.

  ENDMETHOD.


  METHOD get_house.

      ls_house = VALUE #(
        house_id  =   me->house_id
        street    =   me->street
        post_code =   me->post_code
        city      =   me->city
      ).

  ENDMETHOD.


  METHOD z08house_fill.

    DATA lt_houses TYPE TABLE OF z08house.

    lt_houses = VALUE #(
      ( house_id = 1
        street = 'Königstraße 10'
        post_code = '47051'
        city = 'Duisburg' )

      ( house_id = 2
        street = 'Bahnhofstraße 25'
        post_code = '40210'
        city = 'Düsseldorf' )

      ( house_id = 3
        street = 'Domstraße 5'
        post_code = '50667'
        city = 'Köln' )

      ( house_id = 4
        street = 'Marktstraße 18'
        post_code = '45127'
        city = 'Essen' )

      ( house_id = 5
        street = 'Berliner Platz 7'
        post_code = '48143'
        city = 'Münster' )
    ).

    MODIFY z08house FROM TABLE @lt_houses.

  ENDMETHOD.


ENDCLASS.





