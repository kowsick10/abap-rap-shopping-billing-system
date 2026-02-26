@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bill Item Interface'
define view entity ZI_SHOP_BITM_M
  as select from zshop_bitm_m
  association to parent ZI_SHOP_BHDR_M as _Header on $projection.bill_id = _Header.bill_id
{
  key bill_id,
  key item_no,
      product_id,
      quantity,
      @Semantics.amount.currencyCode: 'currency'
      price,
      currency,
      _Header
}
