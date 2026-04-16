@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Supplement Child entity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZATS_Aks_BOOKSUPPL as select from /dmo/booksuppl_m
association to parent ZATS_Aks_BOOKING  as _Booking
    on $projection.TravelId  = _Booking.TravelId and
       $projection.BookingId = _Booking.BookingId
association of one to one ZATS_Aks_TRAVEL as _travel 
on $projection.TravelId  = _travel.TravelId    

association of one to one /DMO/I_Supplement as _Supplement on  
$projection.SupplementId = _Supplement.SupplementID

association of one to one /DMO/I_SupplementText as _supplementtext on
$projection.SupplementId = _supplementtext.SupplementID
{
    key /dmo/booksuppl_m.travel_id as TravelId,
    key /dmo/booksuppl_m.booking_id as BookingId,
    key /dmo/booksuppl_m.booking_supplement_id as BookingSupplementId,
    /dmo/booksuppl_m.supplement_id as SupplementId,
     @Semantics.amount.currencyCode: 'CurrencyCode'
    /dmo/booksuppl_m.price as Price,
    /dmo/booksuppl_m.currency_code as CurrencyCode,
    @Semantics.systemDateTime.lastChangedAt: true
    /dmo/booksuppl_m.last_changed_at as LastChangedAt,
    _Booking,
    _travel ,
    _Supplement,
    _supplementtext
}
