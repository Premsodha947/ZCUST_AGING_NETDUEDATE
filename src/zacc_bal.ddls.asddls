@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BALANCE AMOUNT'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZACC_BAL
  with parameters
    key_date : vdm_v_key_date
  as select from I_OperationalAcctgDocItem as a
  
    inner join      I_JournalEntry                                as c  on(
       c.AccountingDocument = a.AccountingDocument
       and c.FiscalYear     = a.FiscalYear
       and c.CompanyCode    = a.CompanyCode
     )
{ 
  key a.AccountingDocument,
  key a.CompanyCode,
  key a.FiscalYear,
      a.InvoiceReference,
      a.InvoiceReferenceFiscalYear,

      cast(a.AmountInCompanyCodeCurrency as abap.dec( 20, 2 ) ) as clearedamt

}
where
  a.InvoiceReference is not initial
  and a.PostingDate <= $parameters.key_date
  and  c.IsReversal                 =  ''
  and  c.IsReversed                 =  ''
