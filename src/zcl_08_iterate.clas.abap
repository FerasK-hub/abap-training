CLASS zcl_08_iterate DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_08_iterate IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    TYPES ty_fibo TYPE STANDARD TABLE OF i
                  WITH EMPTY KEY.

    DATA(lt_fibo) = VALUE ty_fibo(
      ( 0 )
      ( 1 )
    ).


    DO 20 TIMES.

      IF sy-index EQ 1  OR sy-index EQ 2.

        out->write(   |{ sy-index  WIDTH = 4 ALIGN = LEFT }: { lt_Fibo[  sy-index   ] WIDTH = 10
               ALIGN = RIGHT }|    ).


      ELSEIF sy-index  GE 3 .

        APPEND

        lt_Fibo[  sy-index  - 1  ]  + lt_Fibo[  sy-index  - 2 ]

        TO lt_fibo.


        data(lv_t) =  sy-index .

        out->write(   |{ sy-index  WIDTH = 4 ALIGN = LEFT }: { lt_Fibo[  sy-index   ] WIDTH = 10
           ALIGN = RIGHT }|    ).


      ENDIF.

    ENDDO.

  ENDMETHOD.
ENDCLASS.
