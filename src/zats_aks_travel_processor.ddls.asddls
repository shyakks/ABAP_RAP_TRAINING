@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection for Travel root entity'
@Metadata.ignorePropagatedAnnotations: false
@VDM.viewType: #CONSUMPTION
define root view entity ZATS_AKS_TRAVEL_PROCESSOR as projection on ZATS_Aks_TRAVEL
{
   key TravelId,
   AgencyId,
   CustomerId,
   BeginDate,
   EndDate,
   BookingFee,
   TotalPrice,
   CurrencyCode,
   Description,
   OverallStatus,
   CreatedBy,
   CreatedAt,
   LastChangedBy,
   LastChangedAt,
   /* Associations */
   _Agency,
   _Booking : redirected to composition child ZATS_AKS_BOOKING_processor,
   _Currency,
   _Customer,
   _Overallstatus 
}
