import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:venue_flow_app/core/enums/form_type.dart';
import 'package:venue_flow_app/features/form/domain/add_form_version_request.dart';
import 'package:venue_flow_app/features/form/domain/create_form_response.dart';

import '../../../core/domain/paged_response.dart';
import '../domain/create_form_request.dart';
import '../domain/form_list_id.dart';
import '../domain/form_list_item.dart';
import '../domain/form_version.dart';
import 'form_repository.dart';

part 'form_controller.g.dart';

@riverpod
class FormController extends _$FormController {
  @override
  FutureOr<void> build() {}

  Future<CreateFormResponse> createForm({
    required CreateFormRequest request,
  }) async {
    final respository = ref.watch(formRepositoryProvider);
    return await respository.createForm(request: request);
  }

  Future<PagedResponse<FormListId>> getForms({
    int page = 1,
    int pageSize = 10,
    String? searchTerm,
  }) async {
    final respository = ref.watch(formRepositoryProvider);
    return await respository.getForms(page: page, pageSize: pageSize,searchTerm:searchTerm);
  }

  Future<FormListItem> getFormById({required String formId}) async {
    final respository = ref.watch(formRepositoryProvider);
    return await respository.getFormById(formId: formId);
  }

  Future<List<FormVersion>> loadFormVersionsById({
    required String formId,
  }) async {
    final repository = ref.watch(formRepositoryProvider);
    return await repository.loadFormVersionsById(formId: formId);
  }

  ///
  /// Add a new form version to an existing form
  ///
  Future<FormVersion> addNewFormVersion({
    required String formId,
    required AddFormVersionRequest addFormVersionRequest,
  }) async {
    final repository = ref.watch(formRepositoryProvider);

    return await repository.addNewFormVersion(
      formId: formId,
      addFormVersionRequest: addFormVersionRequest,
    );
  }

  ///
  /// Remove a selected form
  ///
  Future<String> deleteForm({required String formId}) async {
    final repository = ref.watch(formRepositoryProvider);

    return await repository.deleteForm(formId: formId);
  }
}

// @riverpod
// class FormDetails extends _$FormDetails {
//   @override
//   Future<FormListItem> build(String formId) async {
//     final repository = ref.watch(formRepositoryProvider);
//     return await repository.getFormById(formId: formId);
//   }
// }

final formDetailsProvider = FutureProvider.family<FormListItem, String>((
  ref,
  formId,
) async {
  final controller = ref.read(formControllerProvider.notifier);

  return controller.getFormById(formId: formId);
});
