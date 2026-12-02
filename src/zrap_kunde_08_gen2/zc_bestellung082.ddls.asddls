@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: 'Interface View Entity Bestellung'
}
@AccessControl.authorizationCheck: #MANDATORY
define view entity ZC_BESTELLUNG082
  as projection on ZI_BESTELLUNG082
  association [1..1] to ZI_BESTELLUNG082 as _BaseEntity on $projection.BESTELLNR = _BaseEntity.BESTELLNR
{
  key BestellNr,
  KundenNr,
  Datum,
  @Semantics: {
    Amount.Currencycode: 'Waehrung'
  }
  Summe,
  Rabatt,
  Info,
  Status,
  @Semantics.currencyCode: true
  Waehrung,
  _Kunde : redirected to parent ZC_KUNDE082,
  _BaseEntity
}
