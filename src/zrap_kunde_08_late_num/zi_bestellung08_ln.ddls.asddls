@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View Entity Bestellung'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BESTELLUNG08_LN
  as select from zdb_bestel08_ln

  association        to parent ZI_KUNDE08_LN as _Kunde  on $projection.KundenNr = _Kunde.KundenNr

  association [0..1] to ZI_Status08VH        as _Status on $projection.Status = _Status.Status


{
  key bstnr        as Bstnr,
      kdnr         as KundenNr,
      datum        as Datum,
      @Semantics.amount.currencyCode : 'Waehrung'
      summe        as Summe,
      rabatt       as Rabatt,
      info         as Info,
      status       as Status,
      _Status.Text as StatusText,
      waehrung     as Waehrung,


      _Kunde,
      _Status
}
