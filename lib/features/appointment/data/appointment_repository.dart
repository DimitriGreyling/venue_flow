import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:venue_flow_app/features/appointment/domain/appointment_month.dart';
import '../../../core/domain/api_response.dart';
import '../../../core/network/dio_client.dart';
import '../domain/appointment.dart';

part 'appointment_repository.g.dart';

class AppointmentsRepository {
  final Dio _dio;

  AppointmentsRepository(this._dio);

  Future<List<Appointment>> getCalendarAppointments({
    required DateTime fromUtc,
    required DateTime toUtc,
  }) async {
    final response = await _dio.get(
      '/appointments/my',
      // queryParameters: {
      //   'fromUtc': fromUtc.toUtc().toIso8601String(),
      //   'toUtc': toUtc.toUtc().toIso8601String(),
      // },
    );

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<List<Appointment>>.fromJson(
      response.data as Map<String, dynamic>,
      (json) {
        if (json is! List<dynamic>) {
          throw const FormatException(
            'Invalid customers response: expected a list.',
          );
        }

        return json.map((item) {
          if (item is! Map<String, dynamic>) {
            throw const FormatException('Invalid customer response.');
          }

          return Appointment.fromJson(item);
        }).toList();
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not get customers details.',
      );
    }

    return convertedResponse.data!;
  }

  ///
  ///Bring back all appointments for a specific month and year, with the appointment IDs only. This is used to display the calendar with dots on the days that have appointments.
  ///Only Ids are brought back and counts not actual appointment information
  Future<AppointmentMonth> getCalendarAppointmentIds({
    required int year,
    required int month,
  }) async {
    final res = await _dio.get(
      '/appointments/calendar-month',
      queryParameters: {'year': year, 'month': month},
    );

    // Validate the API response.
    if (res.data is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid API response: expected a JSON object.',
      );
    }

    final responseJson = res.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<AppointmentMonth>.fromJson(
      responseJson,
      (json) {
        if (json is! Map<String, dynamic>) {
          throw const FormatException('Invalid customer details response.');
        }

        return AppointmentMonth.fromJson(json);
      },
    );

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not load customer details.',
      );
    }

    // Ensure the response contains data.
    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without customer details.',
      );
    }

    return data;
  }

  /// Get All details of the appointment using the ID
  Future<Appointment> getAppointmentInformationById({
    required String appointmentId,
  }) async {
    final res = await _dio.get('/appointments/$appointmentId');

    // Validate the API response.
    if (res.data is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid API response: expected a JSON object.',
      );
    }

    final responseJson = res.data as Map<String, dynamic>;

    // Deserialize the generic API response.
    final convertedResponse = ApiResponse<Appointment>.fromJson(responseJson, (
      json,
    ) {
      if (json is! Map<String, dynamic>) {
        throw const FormatException('Invalid customer details response.');
      }

      return Appointment.fromJson(json);
    });

    // Validate the API operation result.
    if (!convertedResponse.success) {
      throw Exception(
        convertedResponse.message ?? 'Could not load customer details.',
      );
    }

    // Ensure the response contains data.
    final data = convertedResponse.data;

    if (data == null) {
      throw const FormatException(
        'The API returned a successful response without customer details.',
      );
    }

    return data;
  }
}

@riverpod
AppointmentsRepository appointmentsRepository(Ref ref) {
  return AppointmentsRepository(ref.watch(dioProvider));
}
