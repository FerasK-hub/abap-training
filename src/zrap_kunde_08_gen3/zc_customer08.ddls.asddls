@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: 'ZR_CUSTOMER08'
}
@Objectmodel: {
  Supportedcapabilities: [ #UI_PROVIDER_PROJECTION_SOURCE ]
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_CUSTOMER08
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_CUSTOMER08
  association [1..1] to ZR_CUSTOMER08 as _BaseEntity on $projection.CUSTOMERUUID = _BaseEntity.CUSTOMERUUID
{
  @Endusertext: {
    Label: 'UUID', 
    Quickinfo: '16 byte UUID in 16 bytes (raw format)'
  }
  key CustomerUuid,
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
  @Endusertext: {
    Label: 'Angelegt von', 
    Quickinfo: 'Angelegt von Benutzer'
  }
  CreatedBy,
  @Endusertext: {
    Label: 'Angelegt am', 
    Quickinfo: 'Anlegedatum/-uhrzeit'
  }
  CreatedAt,
  @Endusertext: {
    Label: 'Geändert von (lokal)', 
    Quickinfo: 'Letzte Änderung der lokalen Instanz durch Benutzer'
  }
  LastChangedBy,
  @Endusertext: {
    Label: 'Geändert am', 
    Quickinfo: 'Datum und Uhrzeit der letzten Änderung'
  }
  LastChangedAt,
  @Endusertext: {
    Label: 'Geändert am (lokal)', 
    Quickinfo: 'Datum und Uhrzeit der letzten Änderung der lokalen Instanz'
  }
  LocalLastChangedAt,
  _Bestellungen : redirected to composition child ZC_BESTELLUNG08001,
  _BaseEntity
}
