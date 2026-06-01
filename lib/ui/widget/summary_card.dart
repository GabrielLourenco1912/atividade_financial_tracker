import 'package:financial_tracker/common/utils/formatter.dart';
import 'package:flutter/material.dart';

/// Widget to display financial summary information with a modern and compact layout
class SummaryCard extends StatelessWidget {
  /// Total income amount
  final double totalIncome;

  /// Total expense amount
  final double totalExpense;

  /// Current balance amount
  final double balance;

  const SummaryCard({
    super.key,
    required this.totalIncome,
    required this.totalExpense,
    required this.balance,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Define a cor do saldo: Verde se positivo/zero, Vermelho se negativo
    final balanceColor = balance >= 0 ? colorScheme.primary : colorScheme.secondary;

    // A MÁGICA DA COR SUAVE: Mistura a cor do card com 4% (0.04) da cor primária
    final softBackgroundColor = Color.lerp(theme.cardColor, colorScheme.primary, 0.08);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: softBackgroundColor, // Aplicando a nossa nova cor suave
        borderRadius: BorderRadius.circular(24),
        // Adicionada uma borda super sutil para destacar a cor suave
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.05), // Sombra levemente colorida
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // --- SEÇÃO SUPERIOR: SALDO TOTAL ---
          Row(
            children: [
              Icon(
                Icons.account_balance_wallet_rounded,
                color: balanceColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Saldo Total',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.textTheme.bodySmall?.color, // Adapta ao modo escuro/claro
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),

          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              Formatter.formatCurrency(balance),
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: balanceColor,
                letterSpacing: -1.0,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // --- SEÇÃO INFERIOR: MINI CARDS DE RECEITAS E DESPESAS ---
          Row(
            children: [
              // Receitas
              Expanded(
                child: _buildMiniCard(
                  context,
                  title: 'Receitas',
                  amount: Formatter.formatCurrency(totalIncome),
                  icon: Icons.arrow_upward_rounded,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),

              // Despesas
              Expanded(
                child: _buildMiniCard(
                  context,
                  title: 'Despesas',
                  amount: Formatter.formatCurrency(totalExpense),
                  icon: Icons.arrow_downward_rounded,
                  color: colorScheme.secondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniCard(
      BuildContext context, {
        required String title,
        required String amount,
        required IconData icon,
        required Color color,
      }) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2), // Fundo translúcido
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 4),
              Text(
                title,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              amount,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}