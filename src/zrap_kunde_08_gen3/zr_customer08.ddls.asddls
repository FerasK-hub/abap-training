@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZR_CUSTOMER08'
@ObjectModel.supportedCapabilities:
  [#UI_PROVIDER_PROJECTION_SOURCE]
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_CUSTOMER08
  as select from z08_customer

  composition [0..*] of ZR_BESTELLUNG08 as _Bestellungen

{
  key customer_uuid         as CustomerUuid,
      anrede                as Anrede,
      name                  as Name,
      vorname               as Vorname,
      firma                 as Firma,
      strasse               as Strasse,
      ort                   as Ort,
      land                  as Land,
      plz                   as Plz,
      sperre                as Sperre,
      datum                 as Datum,
      @Semantics.amount.currencyCode : 'Waehrung'
      umsatz                as Umsatz,
      fax                   as Fax,
      telefon               as Telefon,
      email                 as Email,
      url                   as Url,
      waehrung              as Waehrung,
      sprache               as Sprache,
      weblogin              as Weblogin,
      webpw                 as Webpw,
      memo                  as Memo,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,


      _Bestellungen
}
