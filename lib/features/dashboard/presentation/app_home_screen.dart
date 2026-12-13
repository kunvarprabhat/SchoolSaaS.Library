import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_saas_library/core/school_core/school_core.dart';
import 'dashboard_screen.dart';

class AppHomeScreen extends StatefulWidget {
  final Color brandColor;

  const AppHomeScreen({super.key, required this.brandColor});

  @override
  State<AppHomeScreen> createState() => _AppHomeScreenState();
}

class _AppHomeScreenState extends State<AppHomeScreen> {
  static const List<CrudModuleConfig> _modules = [
    CrudModuleConfig(
      title: 'Books',
      endpoint: ApiEndpoints.libraryBooks,
      icon: Icons.menu_book_rounded,
      primaryField: 'title',
      secondaryFields: ['author', 'isbn', 'availableCopies'],
      idField: 'bookId',
      createEndpoint: '/api/Library/CreateBook',
      updateEndpoint: '/api/Library/UpdateBook',
      deleteEndpoint: '/api/Library/DeleteBook',
      formFields: [
        CrudFieldSpec(key: 'title', label: 'Book Title'),
        CrudFieldSpec(key: 'author', label: 'Author'),
        CrudFieldSpec(key: 'isbn', label: 'ISBN', required: false),
        CrudFieldSpec(key: 'totalCopies', label: 'Total Copies', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Issue / Return',
      endpoint: ApiEndpoints.libraryIssuedBooks,
      icon: Icons.swap_horiz_rounded,
      primaryField: 'bookTitle',
      secondaryFields: ['studentName', 'dueDate', 'status'],
      createEndpoint: ApiEndpoints.libraryIssueBook,
      formFields: [
        CrudFieldSpec(key: 'bookId', label: 'Book ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'studentId', label: 'Student ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'dueDate', label: 'Due Date', type: CrudFieldType.date),
      ],
    ),
    CrudModuleConfig(
      title: 'Fines',
      endpoint: ApiEndpoints.libraryFines,
      icon: Icons.gavel_rounded,
      primaryField: 'studentName',
      secondaryFields: ['bookTitle', 'fineAmount', 'status'],
    ),
    CrudModuleConfig(
      title: 'Inventory',
      endpoint: ApiEndpoints.libraryKiosk,
      icon: Icons.inventory_2_rounded,
      primaryField: 'title',
      secondaryFields: ['rackNumber', 'status'],
    ),
  ];

  void _openModule(int index) {
    final mod = _modules[index];
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(mod.title)),
          body: ApiListView.fromConfig(mod, color: widget.brandColor),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brandColor = widget.brandColor;
    return RoleShell(
      title: 'SchoolSaaS Library',
      brandColor: brandColor,
      onLogout: () => context.go('/login'),
      tabs: [
        RoleShellTab(
          label: 'Home',
          icon: Icons.dashboard_rounded,
          page: AppDashboardScreen(brandColor: brandColor, onOpenModule: _openModule),
        ),
        ..._modules.take(3).map(
              (m) => RoleShellTab(
                label: m.title,
                icon: m.icon,
                page: ApiListView.fromConfig(m, color: brandColor),
              ),
            ),
      ],
    );
  }
}
