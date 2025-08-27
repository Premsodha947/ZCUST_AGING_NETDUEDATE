@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer agent cds'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZCUSTOMER_AGENT_CDS2 as select from I_CustSalesPartnerFunc as a
{
    key a.Customer ,
    key a.SalesOrganization ,
        max(a.Supplier) as agent 
        
}  where a.Supplier is not initial
   group by 
   a.Customer ,
   a.SalesOrganization 
