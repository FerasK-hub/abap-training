@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZI_Land08VH'
@Metadata.ignorePropagatedAnnotations: false
define view entity ZI_Land08VH as select from zdb_land08_vh
{

    @ObjectModel.text.element: ['Text']
    key land as Land,
    
    @Semantics.text: true
    text as Text
}
