@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer aAging report cube'

@Metadata.ignorePropagatedAnnotations: true
@Analytics.dataCategory: #CUBE
@ObjectModel.modelingPattern: #ANALYTICAL_CUBE
@ObjectModel.supportedCapabilities: [ #ANALYTICAL_PROVIDER, #SQL_DATA_SOURCE, #CDS_MODELING_DATA_SOURCE ]

@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZCUST_AGING_DUE_DATE_CUBE
  with parameters

    key_date : vdm_v_key_date,
    day1     : int4,
    day2     : int4,
    day3     : int4,
    day4     : int4,
    day5     : int4,
    day6     : int4,
    fday1    : int4,
    fday2    : int4

  as select from ZCUST_AGING_DUE_CDS ( key_date : $parameters.key_date , day1 : $parameters.day1 , day2 : $parameters.day2 ,
                                           day3 : $parameters.day3 , day4 : $parameters.day4 , day5 : $parameters.day5 , day6 : $parameters.day6 ,
                                            fday1 : $parameters.fday1 , fday2 : $parameters.fday2  ) as a
{
  key a.Customer,
  key a.AccountingDocument,
  key a.DocumentReferenceID,
  key a.agent,
  key a.CustomerName,
      a.FiscalYear,
      a.BillingDocument,
      a.CCODE,
      a.NetDueDate,
      a.PostingDate,
      a.DocumentDate,
      a.AccountingDocumentType,
      a.Zdays,
      SearchTerm1,
      SearchTerm2,
      a.PaymentTerms,
      a.PaymentTermsDes,

      a.CustomerAccountGroup,
      a.AccountGroupName,
      a.TransactionCurrency,
      a.CompanyCodeCurrency,
      sum(a.AmountInTransactionCurrency) as AmountInTransactionCurrency,
      sum(a.AmountInCompanyCodeCurrency) as AmountInCompanyCodeCurrency,
      sum(a.amt1 )                       as amt1,
      sum(a.amt2 )                       as amt2,
      sum(a.amt3 )                       as amt3,
      sum(a.amt4 )                       as amt4,
      sum(a.amt5 )                       as amt5,
      sum(a.amt6 )                       as amt6,
      sum(a.above_amt6)                  as above_amt6,

      sum(a.BalAmt)                      as BalAmt,
      sum(a.BalAmt_INFRGN_CR)            as BALAMNTINFRNGN,  

      sum(a.Fut_amt1 )                   as Fut_amt1,
      sum(a.Fut_amt2 )                   as Fut_amt2,
      sum(a.Fut_abov_amt2 )              as Fut_abov_amt2
 
      


}
group by
  a.Customer,
  a.AccountingDocument,
  a.DocumentReferenceID,
  a.AccountingDocumentType,
  a.agent,
  a.CustomerName,
  a.FiscalYear,
  a.BillingDocument,
  a.CCODE,
  a.NetDueDate,
  a.PostingDate,
  a.DocumentDate,
  a.Zdays,
  a.CompanyCodeCurrency,
  a.CustomerAccountGroup,
  a.AccountGroupName,
  a.TransactionCurrency,
  SearchTerm1,
  SearchTerm2,
  a.PaymentTerms,
  a.PaymentTermsDes

