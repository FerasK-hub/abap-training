CLASS zcl_08_dbtab_fill DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_08_dbtab_fill IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



    DATA lt_land TYPE STANDARD TABLE OF zdb_status08_vh
                WITH EMPTY KEY.

    lt_land = VALUE #(
      ( status = 'BO' text = 'offen' )
      ( status = 'BB' text = 'bearbeitet' )
      ( status = 'ST' text = 'storniert' )

    ).


    MODIFY zdb_status08_vh
      FROM TABLE @lt_land.

    out->write( |{ sy-dbcnt } Datensätze wurden eingefügt.| ).


  ENDMETHOD.
ENDCLASS.
