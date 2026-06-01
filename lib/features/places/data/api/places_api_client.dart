import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../../core/network/api_urls.dart';
import '../dto/filter_places_request_dto.dart';
import '../dto/place_dto.dart';

part 'places_api_client.g.dart';

/// Retrofit-клиент учебного API (ЛР4).
@RestApi()
abstract class PlacesApiClient {
  factory PlacesApiClient(Dio dio, {String baseUrl}) = _PlacesApiClient;

  @GET(ApiUrls.places)
  Future<List<PlaceDto>> getPlaces();

  @POST(ApiUrls.filteredPlaces)
  Future<List<PlaceDto>> getFilteredPlaces({
    @Body() required FilterPlacesRequestDto filter,
  });

  @GET('/place/{placeId}')
  Future<PlaceDto> getPlaceDetails(@Path('placeId') int placeId);
}
