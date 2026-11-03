@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root View Entity Kunde'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_KUNDE08_LN
  as select from zdb_kunde08_ln

  composition [0..*] of ZI_BESTELLUNG08_LN as _Bestellungen

  association [0..1] to ZI_Sperre08VH      as _SperreText on $projection.Sperre = _SperreText.Sperre

  association [0..1] to ZI_Ort08VH         as _Ort        on $projection.Ort = _Ort.Ort

  association [0..1] to ZI_Land08VH        as _Land       on $projection.Land = _Land.Land
  
  



{
  key kdnr                     as KundenNr,
      anrede                   as Anrede,
      name                     as Name,
      vorname                  as Vorname,
      firma                    as Firma,
      strasse                  as Strasse,
      ort                      as Ort,
      land                     as Land,
      _Land.Text               as landText,
      plz                      as Plz,
      sperre                   as Sperre,
      _SperreText.Beschreibung as SperreBeschreibung,
      datum                    as Datum,
      @Semantics.amount.currencyCode : 'Waehrung'
      umsatz                   as Umsatz,
      fax                      as Fax,
      telefon                  as Telefon,
      email                    as Email,
      url                      as Url,
      waehrung                 as Waehrung,
      sprache                  as Sprache,
      weblogin                 as Weblogin,
      webpw                    as Webpw,
      memo                     as Memo,



      _Bestellungen,
      _SperreText,
      _Ort,
      _Land
}
