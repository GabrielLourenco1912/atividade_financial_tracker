import 'package:flutter/material.dart';
import '../../domain/entity/transaction_entity.dart';
import '../../common/utils/formatter.dart';

class AllTransactionsPage extends StatefulWidget {
  final List<TransactionEntity> transactions;

  const AllTransactionsPage({
    super.key,
    required this.transactions,
  });

  @override
  State<AllTransactionsPage> createState() => _AllTransactionsPageState();
}

class _AllTransactionsPageState extends State<AllTransactionsPage> {
  late List<TransactionEntity> _localTransactions;

  bool _isAscending = false;

  @override
  void initState() {
    super.initState();
    _localTransactions = List.from(widget.transactions);
  }

  void _toggleSortOrder() {
    setState(() {
      _isAscending = !_isAscending;

      _localTransactions.sort((a, b) {
        if (_isAscending) {
          return a.date.compareTo(b.date);
        } else {
          return b.date.compareTo(a.date);
        }
      });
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
          'Todas as Transações',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isAscending ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
            ),
            tooltip: _isAscending ? 'Mais antigas primeiro' : 'Mais recentes primeiro',
            onPressed: _toggleSortOrder,
          ),
        ],
      ),
      body: Stack(
        children: [
          Container(
            height: size.height * 0.25,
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
            child: _localTransactions.isEmpty
                ? _buildEmptyState(context)
                : ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _localTransactions.length,
              itemBuilder: (context, index) {
                final transaction = _localTransactions[index];

                final isIncome = transaction.type == TransactionType.income;
                final color = isIncome ? Colors.green : Colors.red;
                final icon = isIncome ? Icons.arrow_upward : Icons.arrow_downward;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: Colors.grey.shade300,
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      radius: 22,
                      backgroundColor: color.withValues(alpha: 0.2),
                      child: Icon(icon, color: color),
                    ),
                    title: Text(
                      transaction.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      Formatter.formatDate(transaction.date),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    trailing: Text(
                      Formatter.formatCurrency(transaction.amount),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(32),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.receipt_long,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              'Nenhuma transação registrada.',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}