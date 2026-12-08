import 'package:freezed_annotation/freezed_annotation.dart';

@freezed
enum OperationResultCode {
  success,

  //User
  userCreated,
  authentication,
  userRegistration,

  // Authentication
  invalidCredentials,
  userNotFound,
  accountLocked,
  emailNotConfirmed,

  // Password
  passwordResetRequest,
  invalidPasswordResetToken,

  // Validation
  validationFailed,
  invalidRequest,
  inValidRequestDetailsProvide,

  // General
  notFound,
  alreadyExists,
  conflict,
  unauthorized,
  forbidden,
  internalError,

  //Global Exceptions
  resourceNotFound,
  forbiddenResource,
  invalidOperation,
  internalServerError,

  //DB
  internalDBError,
}
