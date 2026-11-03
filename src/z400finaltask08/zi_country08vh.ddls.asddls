@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZI_COUNTRY08VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_COUNTRY08VH
  as select from zdb_country08
{
  key country     as Country,
      countryname as Countryname
}
