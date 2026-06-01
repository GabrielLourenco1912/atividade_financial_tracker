import '../../common/config/dependencies.dart';
import '../../common/types/date_filter_type.dart';
import '../../domain/entity/transaction_entity.dart';
import 'package:financial_tracker/ui/controller/home_page_controller.dart';
import 'package:financial_tracker/ui/widget/date_filter_transactions.dart';
import 'package:financial_tracker/ui/widget/summary_carousel.dart';
import 'package:financial_tracker/ui/widget/transaction_sheet.dart';
import 'package:financial_tracker/ui/widget/transaction_sheets_card.dart';
import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:financial_tracker/ui/view/all_transactions_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomePageController viewModelController;
  bool _isFilterVisible = false;

  @override
  void initState() {
    viewModelController = injector.get<HomePageController>();
    viewModelController.load.execute();
    super.initState();
  }

  void _toggleFilterVisibility() {
    setState(() {
      _isFilterVisible = !_isFilterVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Controle Financeiro',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          Watch((context) {
            final isVisible = viewModelController.isFilterVisible.value;
            return IconButton(
              icon: Icon(isVisible ? Icons.filter_list_off : Icons.filter_list),
              tooltip: isVisible ? 'Ocultar filtros' : 'Mostrar filtros',
              onPressed: viewModelController.toggleFilterVisibility,
            );
          }),
          IconButton(
            icon: const Icon(Icons.receipt_long),
            tooltip: 'Visualizar todas as transações',
            onPressed: () {
              final allTransactions = [
                ...viewModelController.incomes.value,
                ...viewModelController.expenses.value,
              ];

              final sortedTransactions = allTransactions.toList()
                ..sort((a, b) => b.date.compareTo(a.date));

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AllTransactionsPage(
                    transactions: sortedTransactions,
                  ),
                ),
              );
            },
          )
        ],
      ),
      body: Stack(
        children: [
          Container(
            height: size.height * 0.35,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colorScheme.primary,
                  colorScheme.primary.withValues(alpha: 0.7),
                ],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
          ),

          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(height: 16),

                  // Carrossel flutuando sobre a borda do header
                  Watch((context) {
                    final income = viewModelController.totalIncome.value;
                    final expense = viewModelController.totalExpense.value;
                    return SummaryCarousel(
                      totalIncome: income,
                      totalExpense: expense,
                    );
                  }),

                  // Filtro Animado
                  Watch((context) {
                    final isVisible = viewModelController.isFilterVisible.value;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      height: isVisible ? null : 0,
                      margin: isVisible ? const EdgeInsets.symmetric(horizontal: 16, vertical: 8) : EdgeInsets.zero,
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: isVisible ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          )
                        ] : [],
                      ),
                      child: isVisible
                          ? DateFilterTransactions(
                        filtro: (
                        type: viewModelController.filterType,
                        startDate: viewModelController.startDate,
                        endDate: viewModelController.endDate,
                        ),
                        onFilterChanged: (startDate, endDate) {
                          viewModelController.searchTransactionsByDate
                              .execute(startDate!, endDate!);
                        },
                        onUpdateFilter: (type, startDate, endDate) {
                          viewModelController.setFiltersParams(
                            type, startDate, endDate,
                          );
                        },
                        onAllTransactionsFiltered: () {
                          viewModelController.load.execute();
                        },
                        onTapHideFilter: _toggleFilterVisibility,
                      )
                          : const SizedBox.shrink(),
                    );
                  }),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildCustomActionButton(
                            context: context,
                            title: TransactionType.income.namePlural,
                            icon: Icons.arrow_upward_rounded,
                            gradientColors: [
                              Colors.green.shade400,
                              Colors.green.shade600,
                            ],
                            onPressed: () => _showIncomeSheet(context),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildCustomActionButton(
                            context: context,
                            title: TransactionType.expense.namePlural,
                            icon: Icons.arrow_downward_rounded,
                            gradientColors: [
                              Colors.red.shade400,
                              Colors.red.shade600,
                            ],
                            onPressed: () => _showExpenseSheet(context),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Watch((context) {
                    final incomes = viewModelController.incomes.value;
                    final expenses = viewModelController.expenses.value;
                    return TransactionCardSheets(
                      incomeTransactions: incomes,
                      expenseTransactions: expenses,
                      onDelete: (id) {
                        viewModelController.deleteTransaction.execute(id);
                      },
                      onUpdate: (transaction) {
                        _showEditSheet(context, transaction);
                      },
                      undoDelete: viewModelController.undoDelectedTransaction,
                      scaffoldContext: context,
                    );
                  }),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomActionButton({
    required BuildContext context,
    required String title,
    required IconData icon,
    required List<Color> gradientColors,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradientColors,
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColors.last.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onPressed,
          splashColor: Colors.white.withValues(alpha: 0.2),
          highlightColor: Colors.white.withValues(alpha: 0.1),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showIncomeSheet(BuildContext context) {
    TransactionSheet.show(
      context: context,
      type: TransactionType.income,
      submitCommand: viewModelController.saveTransaction,
    );
  }

  void _showExpenseSheet(BuildContext context) {
    TransactionSheet.show(
      context: context,
      type: TransactionType.expense,
      submitCommand: viewModelController.saveTransaction,
    );
  }

  void _showEditSheet(BuildContext context, TransactionEntity transaction) {
    TransactionSheet.show(
      context: context,
      type: transaction.type,
      submitCommand: viewModelController.updateTransaction,
      transactionToEdit: transaction,
    );
  }
}