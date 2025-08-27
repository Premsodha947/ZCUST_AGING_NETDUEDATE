@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Ageing CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZCUST_AGING_DUE_CDS
  with parameters

    @Environment.systemField:#USER_DATE
    key_date : vdm_v_key_date,

    day1     : int4,
    day2     : int4,
    day3     : int4,
    day4     : int4,
    day5     : int4,
    day6     : int4,
    fday1    : int4,
    fday2    : int4


  as select from    I_OperationalAcctgDocItem                     as a
    left outer join I_Customer                                    as b  on b.Customer = a.Customer
    left outer join I_CustomerAccountGroupText                    as CG on(
      CG.CustomerAccountGroup = b.CustomerAccountGroup
      and CG.Language         = 'E'
    )
    inner join      I_JournalEntry                                as c  on(
       c.AccountingDocument = a.AccountingDocument
       and c.FiscalYear     = a.FiscalYear
       and c.CompanyCode    = a.CompanyCode
     )
    left outer join ZBAL_AMOUNT( key_date: $parameters.key_date ) as e  on(
       e.InvoiceReference               = a.AccountingDocument
       and e.InvoiceReferenceFiscalYear = a.FiscalYear
       and e.CompanyCode                = a.CompanyCode

     )
    left outer join ZCUSTOMER_AGENT_CDS                           as d  on(
       d.Customer              = a.Customer
       and d.SalesOrganization = a.CompanyCode
     )
    left outer join       I_PaymentTermsText                            as p on(
      p.PaymentTerms = a.PaymentTerms
      and p.Language = 'E'
    )

    left outer join ZBLNC_2( key_date: $parameters.key_date ) as e1  on(
       e1.InvoiceReference               = a.AccountingDocument
       and e1.InvoiceReferenceFiscalYear = a.FiscalYear
       and e1.CompanyCode                = a.CompanyCode )







{
  key   a.Customer,
  key   a.AccountingDocument,
  key   c.DocumentReferenceID,
  key   d.agent,
  key   b.CustomerName,
        a.AccountingDocumentType,
        a.FiscalYear,
        a.CompanyCode                                                                                                                                                        as CCODE,
        a.NetDueDate,
        a.PostingDate,
        a.DocumentDate,
        a.InvoiceReference,
        a.BillingDocument,
        b._AddressRepresentation.AddressSearchTerm1 as SearchTerm1 ,
        b._AddressRepresentation.AddressSearchTerm2 as SearchTerm2,

        dats_days_between( a.PostingDate ,$parameters.key_date )                                                                                                             as Zdays,

        a.PaymentTerms,
        p.PaymentTermsName as PaymentTermsDes ,
        a.TransactionCurrency,
        a.CompanyCodeCurrency,
        b.CustomerAccountGroup,
        CG.AccountGroupName,

        cast(a.AmountInCompanyCodeCurrency  as abap.dec( 16, 2 ) )                                                                                                           as AmountInCompanyCodeCurrency,
        cast(a.AmountInTransactionCurrency  as abap.dec( 16, 2 ) )                                                                                                           as AmountInTransactionCurrency,

        case when
        dats_days_between( a.PostingDate ,$parameters.key_date ) <= $parameters.day1  and $parameters.key_date >= a.NetDueDate
        then cast(a.AmountInCompanyCodeCurrency as abap.dec( 16, 2 ) )
        else null
        end                                                                                                                                                                  as amt1,

        case when
        dats_days_between( a.PostingDate ,$parameters.key_date ) > $parameters.day1 and
        dats_days_between( a.PostingDate ,$parameters.key_date ) <= $parameters.day2 and $parameters.key_date >= a.NetDueDate
        then  cast(a.AmountInCompanyCodeCurrency as abap.dec( 16, 2 ) )
        else null
        end                                                                                                                                                                  as amt2,

        case when
        dats_days_between( a.PostingDate ,$parameters.key_date ) > $parameters.day2 and
        dats_days_between( a.PostingDate ,$parameters.key_date ) <= $parameters.day3 and $parameters.key_date >= a.NetDueDate
        then  cast(a.AmountInCompanyCodeCurrency as abap.dec( 16, 2 ) )
        else null
        end                                                                                                                                                                  as amt3,

        case when
        dats_days_between( a.PostingDate ,$parameters.key_date ) > $parameters.day3 and
        dats_days_between( a.PostingDate ,$parameters.key_date ) <= $parameters.day4 and $parameters.key_date >= a.NetDueDate
        then  cast(a.AmountInCompanyCodeCurrency as abap.dec( 16, 2 ) )
        else null
        end                                                                                                                                                                  as amt4,

        case when
        dats_days_between( a.PostingDate ,$parameters.key_date ) > $parameters.day4 and
        dats_days_between( a.PostingDate ,$parameters.key_date ) <= $parameters.day5 and $parameters.key_date >= a.NetDueDate
        then  cast(a.AmountInCompanyCodeCurrency as abap.dec( 16, 2 ) )
        else null
        end                                                                                                                                                                  as amt5,

        case when
        dats_days_between(  a.PostingDate ,$parameters.key_date ) > $parameters.day5 and
        dats_days_between(  a.PostingDate ,$parameters.key_date ) <= $parameters.day6 and $parameters.key_date >= a.NetDueDate
        then  cast(a.AmountInCompanyCodeCurrency  as abap.dec( 16, 2 ) )
        else null
        end                                                                                                                                                                  as amt6,


        case when
        dats_days_between( a.PostingDate ,$parameters.key_date ) > $parameters.day6 and $parameters.key_date >= a.NetDueDate
        then  cast(a.AmountInCompanyCodeCurrency as abap.dec( 16, 2 ) )
        else null
        end                                                                                                                                                                  as above_amt6,

        //""""""""""&

        cast( coalesce( cast( a.AmountInCompanyCodeCurrency as abap.dec( 20, 2 ) ), 0  ) +  coalesce( cast( e.clearedamt as abap.dec( 20, 2 ) ), 0  ) as abap.dec( 20, 2 ) ) as BalAmt,
        cast( coalesce( cast( a.AmountInCompanyCodeCurrency as abap.dec( 20, 2 ) ), 0  ) +  coalesce( cast( e.clearedamt as abap.dec( 20, 2 ) ), 0  ) as abap.dec( 20, 2 ) ) as amt_1_6,

 cast( coalesce( cast( a.AmountInTransactionCurrency as abap.dec( 20, 2 ) ), 0  ) +  coalesce( cast( e1.clearedamt as abap.dec( 20, 2 ) ), 0  ) as abap.dec( 20, 2 ) ) as BalAmt_INFRGN_CR,

        e.clearedamt as INR ,
        e1.clearedamt as UDS ,


        dats_days_between( $parameters.key_date , a.NetDueDate )                                                                                                             as NETDAYS,

        case when
        dats_days_between(  $parameters.key_date , a.NetDueDate ) <= $parameters.fday1 and $parameters.key_date < a.NetDueDate
        then cast(a.AmountInCompanyCodeCurrency as abap.dec( 16, 2 ) )
        else null
        end                                                                                                                                                                  as Fut_amt1,

        case when
        dats_days_between( $parameters.key_date , a.NetDueDate ) >  $parameters.fday1 and
        dats_days_between( $parameters.key_date , a.NetDueDate ) <= $parameters.fday2 and $parameters.key_date < a.NetDueDate
        then  cast(a.AmountInCompanyCodeCurrency as abap.dec( 16, 2 ) )
        else null
        end                                                                                                                                                                  as Fut_amt2,


        case when
        dats_days_between( $parameters.key_date , a.NetDueDate ) > $parameters.fday2 and $parameters.key_date < a.NetDueDate
        then  cast(a.AmountInCompanyCodeCurrency as abap.dec( 16, 2 ) )
        else null
        end    
        
        
        
                                                                                                                                                                      as Fut_abov_amt2









}
where
       a.FinancialAccountType       =  'D'
  and  c.IsReversal                 =  ''
  and  c.IsReversed                 =  ''
  and  a.SpecialGLCode              <> 'F'
  and(
       a.ClearingAccountingDocument =  ''
    or a.ClearingDate               > $parameters.key_date
  )

  and  a.PostingDate                <= $parameters.key_date
  and( ( a.AccountingDocumentType <> 'DZ' and a.AccountingDocumentType <> 'AB' )
    or a.InvoiceReference           is initial
  )
