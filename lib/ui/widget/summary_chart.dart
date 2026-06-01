import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../common/utils/formatter.dart';

/// Widget to display financial data in a modern donut chart format
class SummaryChart extends StatelessWidget {
  /// Total income amount
  final double totalIncome;

  /// Total expense amount
  final double totalExpense;

  const SummaryChart({
    super.key,
    required this.totalIncome,
    required this.totalExpense,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Mesma mágica de cor suave aplicada no SummaryCard
    final softBackgroundColor = Color.lerp(theme.cardColor, colorScheme.primary, 0.10);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: softBackgroundColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.15),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- CABEÇALHO ---
          Row(
            children: [
              Icon(
                Icons.donut_large_rounded, // Ícone mais moderno
                color: colorScheme.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Visão Geral',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.textTheme.bodySmall?.color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const Spacer(), // Empurra o conteúdo para o centro do espaço disponível

          // --- CORPO: GRÁFICO OU ESTADO VAZIO ---
          if (totalIncome == 0 && totalExpense == 0)
            _buildEmptyState(context)
          else
            Row(
              children: [
                // Seção do Gráfico (Donut)
                Expanded(
                  flex: 1,
                  child: SizedBox(
                    height: 120, // Altura controlada
                    child: _buildPieChart(context),
                  ),
                ),

                const SizedBox(width: 24), // Espaço entre gráfico e legenda

                // Seção da Legenda
                Expanded(
                  flex: 1,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildLegendItem(
                        context,
                        title: 'Receitas',
                        color: colorScheme.primary, // Corrigido para Verde
                        amount: totalIncome,
                      ),
                      const SizedBox(height: 16),
                      _buildLegendItem(
                        context,
                        title: 'Despesas',
                        color: colorScheme.secondary, // Corrigido para Vermelho
                        amount: totalExpense,
                      ),
                    ],
                  ),
                ),
              ],
            ),

          const Spacer(),
        ],
      ),
    );
  }

  /// Constrói a visualização do gráfico (Estilo Donut)
  Widget _buildPieChart(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return PieChart(
      PieChartData(
        sectionsSpace: 4, // Espaço em branco entre as fatias
        centerSpaceRadius: 35, // Cria o buraco no meio (Donut)
        sections: [
          // Fatia de Receita
          PieChartSectionData(
            value: totalIncome,
            title: '',
            radius: 20, // Espessura da linha do gráfico
            color: colorScheme.primary,
            showTitle: false,
          ),
          // Fatia de Despesa
          PieChartSectionData(
            value: totalExpense,
            title: '',
            radius: 20, // Espessura da linha do gráfico
            color: colorScheme.secondary,
            showTitle: false,
          ),
        ],
        borderData: FlBorderData(show: false),
        pieTouchData: PieTouchData(enabled: false), // Desativa interações para não bugar no carrossel
      ),
    );
  }

  /// Constrói o item da legenda formatado
  Widget _buildLegendItem(
      BuildContext context, {
        required String title,
        required Color color,
        required double amount,
      }) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // Bolinha colorida da legenda
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.textTheme.bodyMedium?.color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        // Valor com FittedBox para evitar quebra de tela
        Padding(
          padding: const EdgeInsets.only(left: 18.0), // Alinha com o texto acima, ignorando a bolinha
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              Formatter.formatCurrency(amount),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
                letterSpacing: -0.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Estado vazio quando não há dados
  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.cardColor.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.pie_chart_outline_rounded,
              size: 32,
              color: theme.colorScheme.primary.withValues(alpha: 0.4),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Nenhuma movimentação',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Adicione transações para ver o gráfico',
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}