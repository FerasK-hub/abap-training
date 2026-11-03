@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZI_SperreVH'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZI_Sperre08VH
  as select from zdb_sperre08_vh
{
  key sperre as Sperre,
  
      text   as Beschreibung
}
