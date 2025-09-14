// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '/providers/resume_provider.dart';
import '/widgets/resume_view.dart';
import '/widgets/customization_controls.dart';
import 'package:resume_generator/services/location_services.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String latLngText = '';
  final LocationService _locationService = LocationService();
  final TextEditingController _nameController =
      TextEditingController(text: "insert-your-name-here");

  @override
  void initState() {
    super.initState();
    _fetchLocation(showSnackBar: false);

    // Auto-fetch resume on app start
    Future.microtask(() {
    ref.read(resumeFutureProvider.notifier).reload(
          name: _nameController.text.trim(),
        );
  });
  }

  // Improved fetch location
  Future<void> _fetchLocation({bool showSnackBar = true}) async {
    setState(() {
      latLngText = 'Fetching location...';
    });

    try {
      final loc = await _locationService.getLocation();

      if (loc != null && loc.latitude != null && loc.longitude != null) {
        setState(() {
          latLngText =
              '${loc.latitude!.toStringAsFixed(6)}, ${loc.longitude!.toStringAsFixed(6)}';
        });
        if (showSnackBar) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Location updated successfully')),
          );
        }
      } else {
        setState(() {
          latLngText = 'Location unavailable';
        });
        if (showSnackBar) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Unable to fetch location')),
          );
        }
      }
    } catch (e) {
      setState(() {
        latLngText = 'Error fetching location';
      });
      if (showSnackBar) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final resumeState = ref.watch(resumeFutureProvider);
    final resumeNotifier = ref.read(resumeFutureProvider.notifier);
    
    // Get screen size for responsive design
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 400;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 2,
        title: const Text(
          'Resume Generator',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                const Icon(Icons.location_on, size: 18),
                const SizedBox(width: 4),
                // Responsive text for location
               Text(
                  latLngText,
                  style: TextStyle(color:Colors.white,fontSize: isSmallScreen ? 10 : 12),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await resumeNotifier.reload(
            name: _nameController.text.trim().isEmpty
                ? "insert-your-name-here"
                : _nameController.text.trim(),
          );
          await _fetchLocation();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(isSmallScreen ? 12 : 16), // Responsive padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 🔎 Input Section - Responsive layout
              Material(
                elevation: 3,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isSmallScreen ? 8 : 12, 
                    vertical: isSmallScreen ? 6 : 8
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: isSmallScreen 
                    ? Column( // Vertical layout for small screens
                        children: [
                          TextField(
                            controller: _nameController,
                            decoration: const InputDecoration(
                              hintText: "Enter name",
                              border: InputBorder.none,
                              prefixIcon: Icon(Icons.person),
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () async {
                                final name = _nameController.text.trim().isEmpty
                                    ? "insert-your-name-here"
                                    : _nameController.text.trim();
                                await resumeNotifier.loadResume(name: name);
                                 _nameController.clear();
                              },
                              icon: const Icon(Icons.search),
                              label: const Text("Fetch"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: const EdgeInsets.symmetric(vertical: 14),
                              ),
                            ),
                          ),
                        ],
                      )
                    : Row( // Horizontal layout for larger screens
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _nameController,
                              decoration: const InputDecoration(
                                hintText: "Enter name",
                                border: InputBorder.none,
                                prefixIcon: Icon(Icons.person),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton.icon(
                            onPressed: () async {
                              final name = _nameController.text.trim().isEmpty
                                  ? "insert-your-name-here"
                                  : _nameController.text.trim();
                              await resumeNotifier.loadResume(name: name);
                               _nameController.clear();
                            },
                            icon: const Icon(Icons.search),
                            label: const Text("Fetch"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                            ),
                          ),
                        ],
                      ),
                ),
              ),

              const SizedBox(height: 20),

              //  Resume Section
              Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: EdgeInsets.all(isSmallScreen ? 12 : 16), // Responsive padding
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: resumeState.when(
                    data: (resume) => ResumeView(resume: resume),
                    loading: () => const SizedBox(
                      height: 200,
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 8),
                            Text('Loading resume...'),
                          ],
                        ),
                      ),
                    ),
                    error: (e, st) => SizedBox(
                      height: 200,
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.error, color: Colors.red),
                            const SizedBox(height: 8),
                            Text(
                              'Failed to load resume: ${e.toString()}',
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () async {
                                await resumeNotifier.reload(
                                  name: _nameController.text.trim().isEmpty
                                      ? "insert-your-name-here"
                                      : _nameController.text.trim(),
                                );
                              },
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Customization Section
              Material(
                elevation: 2,
                borderRadius: BorderRadius.circular(12),
                child: ExpansionTile(
                  leading: const Icon(Icons.settings),
                  title: Text(
                    "Customize Resume",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: isSmallScreen ? 14 : 16, // Responsive font size
                    ),
                  ),
                  children: const [
                    Padding(
                      padding: EdgeInsets.all(12.0),
                      child: CustomizationControls(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blue,
        onPressed: () => _fetchLocation(),
        icon: const Icon(Icons.my_location),
        label: Text(isSmallScreen ? 'Location' : 'Refresh location'), // Responsive label
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}

