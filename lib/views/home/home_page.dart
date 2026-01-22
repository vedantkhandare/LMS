import 'package:flutter/material.dart';
import '../../controllers/home_controller.dart';
import '../widgets/app_bar_widget.dart';
import '../widgets/hero_section.dart';
import '../widgets/stats_section.dart';
import '../widgets/features_section.dart';
import '../widgets/learning_paths_section.dart';
import '../widgets/journey_section.dart';
import '../widgets/testimonials_section.dart';
import '../widgets/companies_section.dart';
import '../widgets/cta_section.dart';
import '../widgets/footer_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController _controller = HomeController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _controller.refresh,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // App Bar
            SliverToBoxAdapter(child: AppBarWidget()),

            // Hero Section
            SliverToBoxAdapter(child: HeroSection(controller: _controller)),

            // Stats Section
            const SliverToBoxAdapter(child: StatsSection()),

            // Features Section
            const SliverToBoxAdapter(child: FeaturesSection()),

            // Learning Paths Section
            SliverToBoxAdapter(
              child: LearningPathsSection(controller: _controller),
            ),

            // Journey Section
            const SliverToBoxAdapter(child: JourneySection()),

            // Testimonials Section
            SliverToBoxAdapter(
              child: TestimonialsSection(controller: _controller),
            ),

            // Companies Section
            const SliverToBoxAdapter(child: CompaniesSection()),

            // CTA Section
            SliverToBoxAdapter(child: CTASection(controller: _controller)),

            // Footer
            const SliverToBoxAdapter(child: FooterWidget()),
          ],
        ),
      ),
    );
  }
}
