@EndUserText.label: 'Bill Header Projection'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@UI: { headerInfo: { typeName: 'Bill', typeNamePlural: 'Bills', title: { value: 'bill_id' } } }
define root view entity ZC_SHOP_BHDR_M
  provider contract transactional_query
  as projection on ZI_SHOP_BHDR_M
{
  @UI.facet: [
    { id: 'HeaderInfo', type: #IDENTIFICATION_REFERENCE, label: 'General Info', position: 10 },
    { id: 'Items', type: #LINEITEM_REFERENCE, label: 'Bill Items', position: 20, targetElement: '_Items' }
  ]

  @UI: { lineItem: [{ position: 10 }], identification: [{ position: 10 }] }
  key bill_id,
  @UI: { lineItem: [{ position: 20 }], identification: [{ position: 20 }] }
  customer_id,
  @UI: { lineItem: [{ position: 30 }], identification: [{ position: 30 }] }
  bill_date,
  @UI: { lineItem: [{ position: 40 }], identification: [{ position: 40 }] }
  total_amount,
  currency,
  /* Associations */
  _Items : redirected to composition child ZC_SHOP_BITM_M
}
