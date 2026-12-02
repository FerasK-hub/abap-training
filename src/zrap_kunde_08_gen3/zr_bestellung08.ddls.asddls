@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ZR_BESTELLUNG08'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZR_BESTELLUNG08
  as select from z08_bestel08

  association to parent ZR_CUSTOMER08 as _Kunde on $projection.CustomerUuid = _Kunde.CustomerUuid

{
  key bstnr                 as Bstnr,
      customer_uuid         as CustomerUuid,
      datum                 as Datum,
      @Semantics.amount.currencyCode : 'Waehrung'
      summe                 as Summe,
      rabatt                as Rabatt,
      info                  as Info,
      status                as Status,
      waehrung              as Waehrung,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      last_changed_by       as LastChangedBy,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt,


      _Kunde
}
