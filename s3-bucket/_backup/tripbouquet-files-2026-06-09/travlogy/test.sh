

start_time=$(date +%s)

echo "Start time: $(date -d @$start_time)"

echo "Start API call"

curl --location 'https://tboapi.travelboutiqueonline.com/AirAPI_V10/AirService.svc/rest/Search/' \
--header 'Content-Type: application/json' \
--header 'Accept-Encoding: gzip' \
--header 'Accept: application/json' \
--data '{"EndUserIp":"111.93.239.98","TokenId":"90b6128f-7cdd-40f8-82b4-77a4e89cb1e6","AdultCount":"1","ChildCount":"0","InfantCount":"0","DirectFlight":false,"OneStopFlight":false,"JourneyType":"2","PreferredAirlines":null,"Segments":[{"Origin":"BOM","Destination":"DXB","FlightCabinClass":"2","PreferredDepartureTime":"2023-08-20","PreferredArrivalTime":"2023-08-20"},{"Origin":"DXB","Destination":"BOM","FlightCabinClass":"2","PreferredDepartureTime":"2023-08-29","PreferredArrivalTime":"2023-08-29"}],"Sources":null,"ResultFareType":2}'

echo "End API call"


end_time=$(date +%s)


echo "End time: $(date -d @$end_time)"
