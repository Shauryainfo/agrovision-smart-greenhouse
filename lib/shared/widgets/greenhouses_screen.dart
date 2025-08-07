import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/greenhouse_model.dart';
import '../../core/providers/greenhouse_provider.dart';
import '../../core/theme/app_theme.dart';
import 'greenhouse_card.dart';
import 'greenhouse_details_screen.dart';
import 'greenhouse_settings_screen.dart';

class GreenhousesScreenWidget extends ConsumerStatefulWidget {
  const GreenhousesScreenWidget({super.key});

  @override
  ConsumerState<GreenhousesScreenWidget> createState() => _GreenhousesScreenWidgetState();
}

class _GreenhousesScreenWidgetState extends ConsumerState<GreenhousesScreenWidget> {
  @override
  void initState() {
    super.initState();
    // Load greenhouses when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(greenhouseProvider.notifier).loadGreenhouses();
    });
  }

  @override
  Widget build(BuildContext context) {
    final greenhouseState = ref.watch(greenhouseProvider);
    
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.subtleGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Modern Header with gradient
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacing20,
                  vertical: AppTheme.spacing16,
                ),
                decoration: BoxDecoration(
                  gradient: AppTheme.successGradient,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(AppTheme.radius24),
                    bottomRight: Radius.circular(AppTheme.radius24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Title and actions
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Greenhouses',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontFamily: AppTheme.fontFamily,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: AppTheme.primaryGradient,
                            borderRadius: BorderRadius.circular(AppTheme.radius16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: IconButton(
                            onPressed: () => _showAddGreenhouseDialog(context),
                            icon: const Icon(Icons.add_rounded, color: Colors.white),
                            tooltip: 'Add Greenhouse',
                          ),
                        ),
                        const SizedBox(width: AppTheme.spacing12),
                        Container(
                          decoration: BoxDecoration(
                            gradient: AppTheme.secondaryGradient,
                            borderRadius: BorderRadius.circular(AppTheme.radius16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: IconButton(
                            onPressed: () => _showFilterDialog(context),
                            icon: const Icon(Icons.filter_list_rounded, color: Colors.white),
                            tooltip: 'Filter',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppTheme.spacing20),
              
              // Modern Search bar
              Container(
                margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacing20),
                decoration: BoxDecoration(
                  gradient: AppTheme.cardGradient,
                  borderRadius: BorderRadius.circular(AppTheme.radius20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search greenhouses...',
                    hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textTertiary,
                      fontFamily: AppTheme.fontFamily,
                    ),
                    prefixIcon: Container(
                      margin: const EdgeInsets.all(AppTheme.spacing8),
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(AppTheme.radius12),
                      ),
                      child: const Icon(
                        Icons.search_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.spacing16,
                      vertical: AppTheme.spacing16,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: AppTheme.spacing20),
              
              // Main content
              Expanded(
                child: greenhouseState.when(
                  data: (state) => _buildGreenhousesList(state),
                  loading: () => _buildLoadingState(),
                  error: (error, stack) => _buildErrorState(error),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: AppTheme.primaryColor),
          const SizedBox(height: AppTheme.spacing16),
          Text(
            'Loading greenhouses...',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(Object error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),
          const SizedBox(height: AppTheme.spacing16),
          Text(
            'Error loading greenhouses',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppTheme.textPrimary,
              fontFamily: AppTheme.fontFamily,
            ),
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            error.toString(),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
              fontFamily: AppTheme.fontFamily,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppTheme.spacing16),
          if (error.toString().contains('database not found')) ...[
            Container(
              padding: const EdgeInsets.all(AppTheme.spacing16),
              margin: const EdgeInsets.symmetric(horizontal: AppTheme.spacing16),
              decoration: BoxDecoration(
                color: AppTheme.cardColor,
                borderRadius: BorderRadius.circular(AppTheme.radius8),
                border: Border.all(color: AppTheme.textTertiary),
              ),
              child: Column(
                children: [
                  Text(
                    'Firestore Database Setup Required',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.info,
                    ),
                  ),
                  const SizedBox(height: AppTheme.spacing8),
                  Text(
                    'Please create the Firestore database in your Firebase project. Check the FIRESTORE_SETUP.md file for instructions.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      fontFamily: AppTheme.fontFamily,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTheme.spacing16),
          ],
          ElevatedButton(
            onPressed: () => ref.read(greenhouseProvider.notifier).loadGreenhouses(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radius12),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacing16,
                vertical: AppTheme.spacing12,
              ),
            ),
            child: Text(
              'Retry',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGreenhousesList(GreenhouseState state) {
    if (state.greenhouses.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.eco_outlined,
              size: 64,
              color: AppTheme.textTertiary,
            ),
            const SizedBox(height: AppTheme.spacing16),
            Text(
              'No greenhouses found',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.textPrimary,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
            const SizedBox(height: AppTheme.spacing8),
            Text(
              'Add your first greenhouse to get started',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
            const SizedBox(height: AppTheme.spacing16),
            ElevatedButton.icon(
              onPressed: () => _showAddGreenhouseDialog(context),
              icon: const Icon(Icons.add_rounded),
              label: Text(
                'Add Greenhouse',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.primaryColor,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.cardColor,
                foregroundColor: AppTheme.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radius12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacing16,
                  vertical: AppTheme.spacing12,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(greenhouseProvider.notifier).loadGreenhouses();
      },
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacing12), // Reduced horizontal padding
        children: [
          // Status Summary Cards
          _buildStatusSummary(state.greenhouses),
          const SizedBox(height: AppTheme.spacing12), // Reduced spacing
          // Greenhouse Cards
          ...state.greenhouses.map((greenhouse) => Padding(
            padding: const EdgeInsets.only(bottom: AppTheme.spacing12), // Reduced bottom padding
            child: GreenhouseCard(
              greenhouse: greenhouse,
              onTap: () => _navigateToDetails(greenhouse),
              onViewDetails: () => _navigateToDetails(greenhouse),
              onSettings: () => _navigateToSettings(greenhouse),
            ),
          )).toList(),
        ],
      ),
    );
  }

  Widget _buildStatusSummary(List<Greenhouse> greenhouses) {
    // Calculate status counts
    int activeCount = greenhouses.where((g) => g.status == GreenhouseStatus.active).length;
    int maintenanceCount = greenhouses.where((g) => g.status == GreenhouseStatus.maintenance).length;
    int offlineCount = greenhouses.where((g) => g.status == GreenhouseStatus.offline).length;
    int errorCount = greenhouses.where((g) => g.status == GreenhouseStatus.error).length;

    return Container(
      height: 70, // Reduced from 80 to 70
      child: Row(
        children: [
          Expanded(
            child: _buildStatusCard('Active', activeCount.toString(), AppTheme.success, Icons.check_circle_rounded),
          ),
          const SizedBox(width: AppTheme.spacing8), // Reduced spacing
          Expanded(
            child: _buildStatusCard('Maintenance', maintenanceCount.toString(), AppTheme.warning, Icons.build_rounded),
          ),
          const SizedBox(width: AppTheme.spacing8), // Reduced spacing
          Expanded(
            child: _buildStatusCard('Offline', offlineCount.toString(), AppTheme.info, Icons.offline_bolt_rounded),
          ),
          const SizedBox(width: AppTheme.spacing8), // Reduced spacing
          Expanded(
            child: _buildStatusCard('Error', errorCount.toString(), AppTheme.errorColor, Icons.error_rounded),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(String label, String count, Color color, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppTheme.radius12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            count,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: AppTheme.spacing4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToDetails(Greenhouse greenhouse) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => GreenhouseDetailsScreen(greenhouse: greenhouse),
      ),
    );
  }

  void _navigateToSettings(Greenhouse greenhouse) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => GreenhouseSettingsScreen(greenhouse: greenhouse),
      ),
    );
  }

  void _showAddGreenhouseDialog(BuildContext context) {
    final nameController = TextEditingController();
    final locationController = TextEditingController();
    final descriptionController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Add New Greenhouse',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppTheme.textPrimary,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Name',
                  hintText: 'Enter greenhouse name',
                  labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                    fontFamily: AppTheme.fontFamily,
                  ),
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textTertiary,
                    fontFamily: AppTheme.fontFamily,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radius12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: AppTheme.cardColor,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacing16,
                    vertical: AppTheme.spacing12,
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.spacing16),
              TextField(
                controller: locationController,
                decoration: InputDecoration(
                  labelText: 'Location',
                  hintText: 'Enter greenhouse location',
                  labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                    fontFamily: AppTheme.fontFamily,
                  ),
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textTertiary,
                    fontFamily: AppTheme.fontFamily,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radius12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: AppTheme.cardColor,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacing16,
                    vertical: AppTheme.spacing12,
                  ),
                ),
              ),
              const SizedBox(height: AppTheme.spacing16),
              TextField(
                controller: descriptionController,
                decoration: InputDecoration(
                  labelText: 'Description',
                  hintText: 'Enter greenhouse description',
                  labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                    fontFamily: AppTheme.fontFamily,
                  ),
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textTertiary,
                    fontFamily: AppTheme.fontFamily,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radius12),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: AppTheme.cardColor,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacing16,
                    vertical: AppTheme.spacing12,
                  ),

                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty && locationController.text.isNotEmpty) {
                final newGreenhouse = Greenhouse(
                  id: '', // Will be set by Firebase
                  name: nameController.text,
                  location: locationController.text,
                  status: GreenhouseStatus.offline,
                  temperature: 0.0,
                  humidity: 0.0,
                  lightLevel: 0.0,
                  soilMoisture: 0.0,
                  sensors: [],
                  lastUpdated: DateTime.now(),
                  description: descriptionController.text.isNotEmpty 
                      ? descriptionController.text 
                      : null,
                  settings: {
                    'targetTemperature': 24.0,
                    'targetHumidity': 65.0,
                    'targetLightLevel': 800.0,
                    'targetSoilMoisture': 75.0,
                    'autoVentilation': true,
                    'autoIrrigation': true,
                    'autoLighting': true,
                  },
                );
                
                ref.read(greenhouseProvider.notifier).addGreenhouse(newGreenhouse);
                Navigator.of(context).pop();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radius12),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppTheme.spacing16,
                vertical: AppTheme.spacing12,
              ),
            ),
            child: Text(
              'Add',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Filter Greenhouses',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppTheme.textPrimary,
            fontFamily: AppTheme.fontFamily,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.check_circle_rounded, color: AppTheme.successColor),
              title: Text(
                'Active',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                // TODO: Implement filter by status
              },
            ),
            ListTile(
              leading: Icon(Icons.build_rounded, color: AppTheme.warning),
              title: Text(
                'Maintenance',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                // TODO: Implement filter by status
              },
            ),
            ListTile(
              leading: Icon(Icons.offline_bolt_rounded, color: AppTheme.info),
              title: Text(
                'Offline',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                // TODO: Implement filter by status
              },
            ),
            ListTile(
              leading: Icon(Icons.error_rounded, color: AppTheme.errorColor),
              title: Text(
                'Error',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontFamily: AppTheme.fontFamily,
                ),
              ),
              onTap: () {
                Navigator.of(context).pop();
                // TODO: Implement filter by status
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontFamily: AppTheme.fontFamily,
              ),
            ),
          ),
        ],
      ),
    );
  }

} 