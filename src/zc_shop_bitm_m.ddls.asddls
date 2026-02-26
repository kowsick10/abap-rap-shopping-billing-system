@EndUserText.label: 'Bill Item Projection'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define view entity ZC_SHOP_BITM_M
  as projection on ZI_SHOP_BITM_M
{
  @UI.lineItem: [{ position: 10 }]
  key bill_id,
  @UI.lineItem: [{ position: 20 }]
  key item_no,
  @UI.lineItem: [{ position: 30 }]
  product_id,
  @UI.lineItem: [{ position: 40 }]
  quantity,
  @UI.lineItem: [{ position: 50 }]
  price,
  currency,
  /* Associations */
  _Header : redirected to parent ZC_SHOP_BHDR_M
}
