@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Balance Amt'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZBAL_AMOUNT
  with parameters
    key_date : vdm_v_key_date
  as select from ZACC_BAL( key_date: $parameters.key_date ) as a

{
  key a.CompanyCode,
      a.InvoiceReference,
      a.InvoiceReferenceFiscalYear,
      sum( a.clearedamt ) as clearedamt
}

group by 
  a.CompanyCode,
  a.InvoiceReference,
  a.InvoiceReferenceFiscalYear
