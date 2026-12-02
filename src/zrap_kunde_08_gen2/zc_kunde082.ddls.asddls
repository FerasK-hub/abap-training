@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: 'Interface View Entity Kunde'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_KUNDE082
  provider contract TRANSACTIONAL_QUERY
  as projection on ZI_KUNDE082
  association [1..1] to ZI_KUNDE082 as _BaseEntity on $projection.KUNDENNR = _BaseEntity.KUNDENNR
{
  key KundenNr,
  Anrede,
  Name,
  Vorname,
  Firma,
  Strasse,
  Ort,
  Land,
  Plz,
  Sperre,
  Datum,
  @Semantics: {
    Amount.Currencycode: 'Waehrung'
  }
  Umsatz,
  Fax,
  Telefon,
  Email,
  Url,
  @Semantics.currencyCode: true
  Waehrung,
  Sprache,
  Weblogin,
  Webpw,
  Memo,
  _Bestellungen : redirected to composition child ZC_BESTELLUNG082,
  _BaseEntity
}
