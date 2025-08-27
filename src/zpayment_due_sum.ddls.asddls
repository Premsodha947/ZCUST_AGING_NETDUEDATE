@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'PAYMENT DUE CDS SUM'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZPAYMENT_DUE_SUM as select from ZPAYMENT_DUE as A

{ 
key   A.CompanyCode,
      A.InvoiceReference,
      A.InvoiceReferenceFiscalYear,
      sum( A.clearedamt ) as clearedamt
  
    
}

group by 
  A.CompanyCode,
  A.InvoiceReference,
  A.InvoiceReferenceFiscalYear
