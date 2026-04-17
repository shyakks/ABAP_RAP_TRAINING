@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Processor Projection entity'
@Metadata.ignorePropagatedAnnotations: false
@VDM.viewType: #CONSUMPTION
define view entity ZATS_AKS_BOOKING_processor as projection on ZATS_Aks_BOOKING
{
    key TravelId,
    key BookingId,
    BookingDate,
    CustomerId,
    CarrierId,
    ConnectionId,
    FlightDate,
    FlightPrice,
    CurrencyCode,
    BookingStatus,
    LastChangedAt,
    /* Associations */
    _BookingStatus,
    _BookingSuppl : redirected to composition child ZATS_AKS_BOOKSUPPL_processort ,
    _Carrier,
    _Connection,
    _Customer,
    _Travel : redirected to parent ZATS_AKS_TRAVEL_PROCESSOR
}
