@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking supplement Processor Projection entity'
@Metadata.ignorePropagatedAnnotations: false
@VDM.viewType: #CONSUMPTION
define view entity ZATS_AKS_BOOKSUPPL_processort as projection on ZATS_Aks_BOOKSUPPL
{
    key TravelId,
    key BookingId,
    key BookingSupplementId,
    SupplementId,
    Price,
    CurrencyCode,
    LastChangedAt,
    /* Associations */
    _Booking : redirected to parent ZATS_AKS_BOOKING_processor,
    _Supplement,
    _supplementtext,
    _travel : redirected to ZATS_AKS_TRAVEL_PROCESSOR
}
