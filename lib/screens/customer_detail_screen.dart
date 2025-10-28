import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../models/Customer.dart';
import '../services/mock_customer_service.dart';

// Provider for individual customer
final customerProvider = FutureProvider.family<Customer?, int>((ref, id) async {
  final service = MockCustomerService();
  return await service.getCustomerById(id);
});

class CustomerDetailScreen extends ConsumerWidget {
  final int customerId;

  const CustomerDetailScreen({super.key, required this.customerId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customerAsync = ref.watch(customerProvider(customerId));
    final currencyFormat = NumberFormat.currency(symbol: '\$');
    final dateFormat = DateFormat('MMM dd, yyyy');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer Details'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Edit - Coming soon!')),
              );
            },
          ),
        ],
      ),
      body: customerAsync.when(
        data: (customer) {
          if (customer == null) {
            return const Center(
              child: Text('Customer not found'),
            );
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                // Header card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  color: Colors.blue.shade50,
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: customer.custActive == true
                            ? Colors.green
                            : Colors.grey,
                        child: Text(
                          customer.custName?.substring(0, 1).toUpperCase() ?? '?',
                          style: const TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        customer.custName ?? 'Unknown',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildBadge(
                            customer.custCustType ?? 'N/A',
                            Colors.blue,
                          ),
                          const SizedBox(width: 8),
                          _buildBadge(
                            customer.custActive == true ? 'ACTIVE' : 'INACTIVE',
                            customer.custActive == true
                                ? Colors.green
                                : Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Account information
                _buildSection(
                  context,
                  'Account Information',
                  Icons.account_balance,
                  [
                    _buildInfoRow(
                      'Account ID',
                      customer.custIdAccount?.toInt().toString() ?? 'N/A',
                    ),
                    _buildInfoRow(
                      'Balance',
                      currencyFormat.format(customer.custBalance ?? 0),
                      valueColor: (customer.custBalance ?? 0) > 0
                          ? Colors.red.shade700
                          : Colors.green.shade700,
                    ),
                    _buildInfoRow(
                      'Credit Limit',
                      currencyFormat.format(customer.custCreditLimit ?? 0),
                    ),
                    _buildInfoRow(
                      'Discount',
                      '${customer.custDiscount?.toStringAsFixed(1) ?? '0'}%',
                    ),
                    _buildInfoRow(
                      'Terms',
                      customer.custTerms ?? 'N/A',
                    ),
                  ],
                ),

                // Contact information
                _buildSection(
                  context,
                  'Contact Information',
                  Icons.contact_mail,
                  [
                    if (customer.custEmail1?.isNotEmpty ?? false)
                      _buildInfoRow('Email', customer.custEmail1!),
                    if (customer.custPhone1?.isNotEmpty ?? false)
                      _buildInfoRow('Phone', customer.custPhone1!),
                    if (customer.custPhone2?.isNotEmpty ?? false)
                      _buildInfoRow('Phone 2', customer.custPhone2!),
                    if (customer.custFax?.isNotEmpty ?? false)
                      _buildInfoRow('Fax', customer.custFax!),
                  ],
                ),

                // Address
                _buildSection(
                  context,
                  'Address',
                  Icons.location_on,
                  [
                    if (customer.custAddress?.isNotEmpty ?? false)
                      _buildInfoRow('Street', customer.custAddress!),
                    if (customer.custAddress2?.isNotEmpty ?? false)
                      _buildInfoRow('Street 2', customer.custAddress2!),
                    _buildInfoRow(
                      'City',
                      customer.custCity ?? 'N/A',
                    ),
                    _buildInfoRow(
                      'State',
                      customer.custState ?? 'N/A',
                    ),
                    _buildInfoRow(
                      'ZIP Code',
                      customer.custZip ?? 'N/A',
                    ),
                    if (customer.custCountry?.isNotEmpty ?? false)
                      _buildInfoRow('Country', customer.custCountry!),
                  ],
                ),

                // Audit information
                if (customer.createdAt != null)
                  _buildSection(
                    context,
                    'Audit Trail',
                    Icons.history,
                    [
                      _buildInfoRow(
                        'Created',
                        dateFormat.format(customer.createdAt!),
                      ),
                      if (customer.custDateOpen != null)
                        _buildInfoRow(
                          'Date Opened',
                          dateFormat.format(customer.custDateOpen!),
                        ),
                    ],
                  ),

                const SizedBox(height: 24),
              ],
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error: $error'),
            ],
          ),
        ),
      ),
      bottomNavigationBar: customerAsync.maybeWhen(
        data: (customer) => customer != null
            ? BottomAppBar(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('View Invoices - Coming soon!'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.receipt),
                        label: const Text('Invoices'),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('View Payments - Coming soon!'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.payment),
                        label: const Text('Payments'),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('View History - Coming soon!'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.history),
                        label: const Text('History'),
                      ),
                    ],
                  ),
                ),
              )
            : null,
        orElse: () => null,
      ),
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    String title,
    IconData icon,
    List<Widget> children,
  ) {
    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).primaryColor),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
