*"--- Handler Class for Bill Header
CLASS lhc_BillHeader DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    " Signature for Instance Authorization
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR BillHeader RESULT result.
ENDCLASS.

CLASS lhc_BillHeader IMPLEMENTATION.
  METHOD get_instance_authorizations.
    LOOP AT keys INTO DATA(ls_key).
      APPEND VALUE #( %tky = ls_key-%tky
                      %update = if_abap_behv=>auth-allowed
                      %delete = if_abap_behv=>auth-allowed ) TO result.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.

*"--- Handler Class for Bill Items
CLASS lhc_BillItem DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    " FIXED: The 'FOR' part must contain 'Entity~Determination'
    METHODS calculateTotalAmount FOR DETERMINE ON MODIFY
      IMPORTING keys FOR BillItem~calculateTotalAmount.
ENDCLASS.

CLASS lhc_BillItem IMPLEMENTATION.
  METHOD calculateTotalAmount.
    " 1. Get the Parent Keys (bill_id) from the items modified
    READ ENTITIES OF ZI_SHOP_BHDR_M IN LOCAL MODE
      ENTITY BillItem
      FIELDS ( bill_id ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_items).

    DATA(lt_header_keys) = lt_items.
    SORT lt_header_keys BY bill_id.
    DELETE ADJACENT DUPLICATES FROM lt_header_keys COMPARING bill_id.

    LOOP AT lt_header_keys INTO DATA(ls_key).
      DATA: lv_total TYPE zshop_bhdr_m-total_amount.

      " 2. Calculate the sum of items for this specific bill
      SELECT SUM( quantity * price )
        FROM zshop_bitm_m
        WHERE bill_id = @ls_key-bill_id
        INTO @lv_total.

      " 3. Update the Header (Parent) with the new Total Amount
      MODIFY ENTITIES OF ZI_SHOP_BHDR_M IN LOCAL MODE
        ENTITY BillHeader
        UPDATE FIELDS ( total_amount )
        WITH VALUE #( ( bill_id = ls_key-bill_id total_amount = lv_total ) ).
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
