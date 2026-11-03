@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZFT08_CUSTOMERS'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_FT08_CUSTOMERS
  provider contract transactional_query
  as projection on ZR_FT08_CUSTOMERS
  association [1..1] to ZR_FT08_CUSTOMERS as _BaseEntity on $projection.Customerid = _BaseEntity.Customerid
{
  key Customerid,
      Salutation,
      LastName,
      FirstName,
      Street,

      City,
      @Consumption.valueHelpDefinition: [
        {
      entity: {
      name: 'ZI_COUNTRY08VH',
      element: 'Country'
        }
       }
      ]
      Country,

      @Consumption.valueHelpDefinition: [
       {
         entity: {
           name: 'ZI_PLZ08VH',
           element: 'Postcode'
         },
         additionalBinding: [
           {
             localElement: 'Country',
             element: 'Country',
             usage: #FILTER
           }
         ]
       }
      ]
      Postcode,
      @Semantics: {
        user.createdBy: true
      }
      CreatedBy,
      @Semantics: {
        systemDateTime.createdAt: true
      }
      CreatedAt,
      @Semantics: {
        user.localInstanceLastChangedBy: true
      }
      LocalLastChangedBy,
      @Semantics: {
        systemDateTime.localInstanceLastChangedAt: true
      }
      LocalLastChangedAt,
      @Semantics: {
        systemDateTime.lastChangedAt: true
      }
      LastChangedAt,
      _BaseEntity
}
