@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View kunde'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_KUNDE08_U
  as projection on ZI_Kunde08_U
  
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
      @Semantics.amount.currencyCode : 'Waehrung'
      Umsatz,
      Fax,
      Telefon,
      Email,
      Url,
      Waehrung,
      Sprache,
      Weblogin,
      Webpw,
      Memo,
      
      /* Associations */
      _Bestellungen : redirected to composition child ZC_Bestellung08_U 
}
