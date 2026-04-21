select r.hotel_id, r.room_name, r.price_per_night
from rooms r
inner join ( select hotel_id, min(price_per_night) as min_price
    from rooms
    group by hotel_id
) as a
on r.hotel_id = a.hotel_id 
and r.price_per_night = a.min_price;