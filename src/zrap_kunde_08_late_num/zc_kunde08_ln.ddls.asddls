@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View kunde'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_KUNDE08_LN
  provider contract transactional_query
  as projection on ZI_KUNDE08_LN

{
  key KundenNr,
      Anrede,
      Name,
      Vorname,
      Firma,
      Strasse,

      @Consumption.valueHelpDefinition: [
      {
      entity: {
      name: 'ZI_Ort08VH',
      element: 'Ort'
      }
      }
      ]
      Ort,


      @Consumption.valueHelpDefinition: [
      {
      entity: {
      name: 'ZI_Land08VH',
      element: 'Land'
      }
      }
      ]
      @ObjectModel.text.element: ['LandText']
      @UI.textArrangement: #TEXT_ONLY
      Land,
      @Semantics.text: true
      landText,



      Plz,

      @Consumption.valueHelpDefinition: [
      {
      entity: {
      name: 'ZI_Sperre08VH',
      element: 'Sperre'
      },
      additionalBinding: [{
      localElement: 'SperreBeschreibung', element: 'Beschreibung'   , usage: #RESULT
       }]
      }
      ]
      Sperre,
      @Semantics.text: true
      SperreBeschreibung,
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
      _Bestellungen : redirected to composition child ZC_BESTELLUNG08_LN


}
