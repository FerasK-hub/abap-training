@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZI_PLZ08VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PLZ08VH as select from zdb_plz08_vh
{
    @UI.lineItem: [{ position: 10 }]
    key country as Country,
    
    @UI.lineItem: [{ position: 11 }]
    key postcode as Postcode,
    
    @UI.lineItem: [{ position: 13 }]
    city as City
}
