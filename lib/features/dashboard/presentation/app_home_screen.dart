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
      createEndpoint: '/api/Library/Books',
      updateEndpoint: '/api/Library/Books',
      deleteEndpoint: '/api/Library/Books',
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
    CrudModuleConfig(
      title: 'Categories',
      endpoint: '/api/Library/Categories',
      icon: Icons.category_rounded,
      primaryField: 'name',
      secondaryFields: ['description', 'isActive'],
      idField: 'id',
      createEndpoint: '/api/Library/Categories',
      updateEndpoint: '/api/Library/Categories',
      deleteEndpoint: '/api/Library/Categories',
      formFields: [
        CrudFieldSpec(key: 'name', label: 'Category Name'),
        CrudFieldSpec(key: 'description', label: 'Description', type: CrudFieldType.multiline, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Authors',
      endpoint: '/api/Library/Authors',
      icon: Icons.person_outline_rounded,
      primaryField: 'name',
      secondaryFields: ['biography', 'isActive'],
      idField: 'id',
      createEndpoint: '/api/Library/Authors',
      updateEndpoint: '/api/Library/Authors',
      deleteEndpoint: '/api/Library/Authors',
      formFields: [
        CrudFieldSpec(key: 'name', label: 'Author Name'),
        CrudFieldSpec(key: 'biography', label: 'Biography', type: CrudFieldType.multiline, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Publishers',
      endpoint: '/api/Library/Publishers',
      icon: Icons.apartment_rounded,
      primaryField: 'name',
      secondaryFields: ['contactEmail', 'phone'],
      idField: 'id',
      createEndpoint: '/api/Library/Publishers',
      updateEndpoint: '/api/Library/Publishers',
      deleteEndpoint: '/api/Library/Publishers',
      formFields: [
        CrudFieldSpec(key: 'name', label: 'Publisher Name'),
        CrudFieldSpec(key: 'contactEmail', label: 'Email', type: CrudFieldType.email, required: false),
        CrudFieldSpec(key: 'phone', label: 'Phone', type: CrudFieldType.phone, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Vendors',
      endpoint: '/api/Library/Vendors',
      icon: Icons.storefront_rounded,
      primaryField: 'name',
      secondaryFields: ['contactPerson', 'phone'],
      idField: 'id',
      createEndpoint: '/api/Library/Vendors',
      updateEndpoint: '/api/Library/Vendors',
      deleteEndpoint: '/api/Library/Vendors',
      formFields: [
        CrudFieldSpec(key: 'name', label: 'Vendor Name'),
        CrudFieldSpec(key: 'contactPerson', label: 'Contact Person', required: false),
        CrudFieldSpec(key: 'phone', label: 'Phone', type: CrudFieldType.phone, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Members',
      endpoint: '/api/Library/Members',
      icon: Icons.card_membership_rounded,
      primaryField: 'memberName',
      secondaryFields: ['membershipNumber', 'memberType', 'status'],
      idField: 'id',
      createEndpoint: '/api/Library/Members',
      updateEndpoint: '/api/Library/Members',
      deleteEndpoint: '/api/Library/Members',
      formFields: [
        CrudFieldSpec(key: 'memberName', label: 'Member Name'),
        CrudFieldSpec(key: 'membershipNumber', label: 'Membership No.'),
        CrudFieldSpec(key: 'memberType', label: 'Type', type: CrudFieldType.dropdown, options: ['Student', 'Teacher', 'Staff']),
      ],
    ),
    CrudModuleConfig(
      title: 'Reservations',
      endpoint: '/api/Library/Reservations',
      icon: Icons.bookmark_added_rounded,
      primaryField: 'bookTitle',
      secondaryFields: ['memberName', 'reservationDate', 'status'],
      createEndpoint: '/api/Library/Reservations',
      formFields: [
        CrudFieldSpec(key: 'bookId', label: 'Book ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'memberId', label: 'Member ID', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'OPAC Catalog',
      endpoint: '/api/Library/Opac/Catalog',
      icon: Icons.manage_search_rounded,
      primaryField: 'title',
      secondaryFields: ['author', 'isbn', 'availableCopies'],
    ),
    CrudModuleConfig(
      title: 'Fine Rules',
      endpoint: '/api/Library/FineRules',
      icon: Icons.rule_rounded,
      primaryField: 'ruleName',
      secondaryFields: ['finePerDay', 'graceDays'],
      idField: 'id',
      createEndpoint: '/api/Library/FineRules',
      updateEndpoint: '/api/Library/FineRules',
      deleteEndpoint: '/api/Library/FineRules',
      formFields: [
        CrudFieldSpec(key: 'ruleName', label: 'Rule Name'),
        CrudFieldSpec(key: 'finePerDay', label: 'Fine Per Day', type: CrudFieldType.number),
        CrudFieldSpec(key: 'graceDays', label: 'Grace Days', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Digital Library',
      endpoint: '/api/Library/Digital',
      icon: Icons.picture_as_pdf_rounded,
      primaryField: 'title',
      secondaryFields: ['resourceType', 'author', 'accessUrl'],
      idField: 'id',
      createEndpoint: '/api/Library/Digital',
      updateEndpoint: '/api/Library/Digital',
      deleteEndpoint: '/api/Library/Digital',
      formFields: [
        CrudFieldSpec(key: 'title', label: 'Resource Title'),
        CrudFieldSpec(key: 'resourceType', label: 'Type', type: CrudFieldType.dropdown, options: ['EBook', 'PDF', 'Video', 'Audio']),
        CrudFieldSpec(key: 'accessUrl', label: 'Resource URL'),
      ],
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
