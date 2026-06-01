import 'summary_card.dart';
import 'summary_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SummaryCarousel extends StatefulWidget {
  /// Total income amount
  final double totalIncome;

  /// Total expense amount
  final double totalExpense;

  const SummaryCarousel({
    super.key,
    required this.totalIncome,
    required this.totalExpense,
  });

  @override
  State<SummaryCarousel> createState() => _SummaryCarouselState();
}

class _SummaryCarouselState extends State<SummaryCarousel>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController(viewportFraction: 0.95);
  int _currentPage = 0;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600), // Animação mais longa e suave
    );
    // Efeito elástico ao carregar a tela
    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.elasticOut,
      ),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: <Widget>[
        // Animated carousel of financial widgets
        AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(scale: _scaleAnimation.value, child: child);
          },
          child: SizedBox(
            height: 240, // Fixed height for carousel
            child: PageView.builder(
              controller: _pageController,
              physics: const BouncingScrollPhysics(), // Efeito de elástico no scroll
              itemCount: 2,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
                HapticFeedback.lightImpact();
              },
              itemBuilder: (context, index) {
                // Removemos o Hero pois em PageViews ele costuma causar glitches visuais
                if (index == 0) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                    child: SummaryCard(
                      totalIncome: widget.totalIncome,
                      totalExpense: widget.totalExpense,
                      balance: widget.totalIncome - widget.totalExpense,
                    ),
                  );
                } else {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      // Passando os dados corretamente (O erro de inversão não é aqui!)
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: SummaryChart(
                          totalIncome: widget.totalIncome,
                          totalExpense: widget.totalExpense,
                        ),
                      ),
                    ),
                  );
                }
              },
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Indicadores (Dots) animados e modernos
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            2,
                (index) => TweenAnimationBuilder(
              tween: Tween<double>(
                begin: 0.0,
                end: _currentPage == index ? 1.0 : 0.0,
              ),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              builder: (context, double value, _) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 6, // Mais fino para ficar mais elegante
                  width: 12 + (value * 16), // Cresce suavemente quando ativo
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? theme.colorScheme.primary
                        : Colors.grey.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Texto de dica sutil
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Text(
            'Arraste para visualizar o ${_currentPage == 0 ? "Gráfico" : "Resumo"}',
            key: ValueKey(_currentPage), // Faz o texto ter um efeito de fade ao trocar
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ],
    );
  }
}