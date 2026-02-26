@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bill Header Interface'
define root view entity ZI_SHOP_BHDR_M
  as select from zshop_bhdr_m
  composition [0..*] of ZI_SHOP_BITM_M as _Items
{
  key bill_id,
      customer_id,
      bill_date,
      @Semantics.amount.currencyCode: 'currency'
      total_amount,
      currency,
      _Items
}
