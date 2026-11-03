@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZI_Ort08VH'
@Metadata.ignorePropagatedAnnotations: false

define view entity ZI_Ort08VH
  as select from /dmo/airport
{
      @UI.hidden: true
  key airport_id as airport,

      city       as Ort
}
