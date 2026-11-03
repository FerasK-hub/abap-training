@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View Bestellung'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_BESTELLUNG08_LN
  as projection on ZI_BESTELLUNG08_LN


{
  key Bstnr,
      KundenNr,
      Datum,
      @Semantics.amount.currencyCode : 'Waehrung'
      Summe,
      Rabatt,
      Info,


      @Consumption.valueHelpDefinition: [
      {
      entity: {
      name: 'ZI_Status08VH',
      element: 'Status'
      }
      }
      ]
      @ObjectModel.text.element: ['StatusText']
      @UI.textArrangement: #TEXT_ONLY
      Status,
      @Semantics.text: true
      StatusText,

      Waehrung,

      /* Associations */
      _Kunde : redirected to parent ZC_KUNDE08_LN
}
