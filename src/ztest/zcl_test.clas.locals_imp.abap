*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS lcl_test DEFINITION CREATE PUBLIC.

  PUBLIC SECTION.

    CLASS-METHODS :
      test RETURNING VALUE(sting) TYPE string .

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_test IMPLEMENTATION.

  METHOD test.

    sting = 'YES' .

  ENDMETHOD.

ENDCLASS.
