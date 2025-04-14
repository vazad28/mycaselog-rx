part of '../app_router.dart';

final casesRoute = AutoRoute(
  path: 'cases',
  page: CasesRoute.page,
  initial: true,
  children: [
    // AutoRoute(path: 'case/:caseID/:activeTab', page: CaseDetailsRoute.page),
    // AutoRoute(path: 'case_pdf/:caseID', page: CasePdfRoute.page),
    // AutoRoute(path: 'add_case/:caseID/:tabIndex', page: AddCaseRoute.page),
  ],
);
