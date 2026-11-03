@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZI_Status08VH'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_Status08VH
  as select from zdb_status08_vh
{

  @ObjectModel.text.element: ['Text']
  key status as Status,
  
  @Semantics.text: true
      text   as Text
}
