CLASS zcl_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


*tsstst


lcl_test=>test( ).

data(lo_t) = new lcl_test( ) .


*qweqweqweqwe

  ENDMETHOD.
ENDCLASS.
