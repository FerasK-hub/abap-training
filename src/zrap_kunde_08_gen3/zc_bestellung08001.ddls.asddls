@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: 'ZR_BESTELLUNG08'
}
@AccessControl.authorizationCheck: #MANDATORY
define view entity ZC_BESTELLUNG08001
  as projection on ZR_BESTELLUNG08
  association [1..1] to ZR_BESTELLUNG08 as _BaseEntity on $projection.BSTNR = _BaseEntity.BSTNR
{
  @Endusertext: {
    Label: 'UUID', 
    Quickinfo: '16 byte UUID in 16 bytes (raw format)'
  }
  key Bstnr,
  @Endusertext: {
    Label: 'UUID', 
    Quickinfo: '16 byte UUID in 16 bytes (raw format)'
  }
  CustomerUuid,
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
  _Kunde : redirected to parent ZC_CUSTOMER08,
  _BaseEntity
}
