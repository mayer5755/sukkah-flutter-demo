import '../models/Customer.dart';

/// Mock customer service with sample data for demo purposes
/// In production, this would connect to Supabase
class MockCustomerService {
  // Sample customers for demonstration
  static final List<Customer> _sampleCustomers = [
    Customer(
      id: 1,
      custName: 'Acme Corporation',
      custIdAccount: 1001,
      custActive: true,
      custEmail1: 'contact@acmecorp.com',
      custPhone1: '(555) 123-4567',
      custAddress: '123 Main Street',
      custCity: 'New York',
      custState: 'NY',
      custZip: '10001',
      custBalance: 15420.50,
      custCreditLimit: 50000.00,
      custDiscount: 5.0,
      custTerms: 'Net 30',
      custCustType: 'Wholesale',
      createdAt: DateTime(2024, 1, 15),
    ),
    Customer(
      id: 2,
      custName: 'Global Trading Inc',
      custIdAccount: 1002,
      custActive: true,
      custEmail1: 'orders@globaltrading.com',
      custPhone1: '(555) 234-5678',
      custAddress: '456 Commerce Blvd',
      custCity: 'Los Angeles',
      custState: 'CA',
      custZip: '90001',
      custBalance: 28750.00,
      custCreditLimit: 75000.00,
      custDiscount: 7.5,
      custTerms: 'Net 45',
      custCustType: 'Wholesale',
      createdAt: DateTime(2024, 2, 1),
    ),
    Customer(
      id: 3,
      custName: 'Retail Solutions LLC',
      custIdAccount: 1003,
      custActive: true,
      custEmail1: 'info@retailsolutions.com',
      custPhone1: '(555) 345-6789',
      custAddress: '789 Business Park',
      custCity: 'Chicago',
      custState: 'IL',
      custZip: '60601',
      custBalance: 5200.00,
      custCreditLimit: 25000.00,
      custDiscount: 3.0,
      custTerms: 'Net 30',
      custCustType: 'Retail',
      createdAt: DateTime(2024, 3, 10),
    ),
    Customer(
      id: 4,
      custName: 'Metro Distributors',
      custIdAccount: 1004,
      custActive: true,
      custEmail1: 'sales@metrodist.com',
      custPhone1: '(555) 456-7890',
      custAddress: '321 Industrial Way',
      custCity: 'Houston',
      custState: 'TX',
      custZip: '77001',
      custBalance: 42100.75,
      custCreditLimit: 100000.00,
      custDiscount: 10.0,
      custTerms: 'Net 60',
      custCustType: 'Wholesale',
      createdAt: DateTime(2023, 11, 5),
    ),
    Customer(
      id: 5,
      custName: 'Coastal Imports',
      custIdAccount: 1005,
      custActive: false,
      custEmail1: 'admin@coastalimports.com',
      custPhone1: '(555) 567-8901',
      custAddress: '555 Harbor Drive',
      custCity: 'Miami',
      custState: 'FL',
      custZip: '33101',
      custBalance: 0.00,
      custCreditLimit: 30000.00,
      custDiscount: 5.0,
      custTerms: 'Net 30',
      custCustType: 'Wholesale',
      createdAt: DateTime(2023, 6, 20),
    ),
  ];

  /// Get all customers
  Future<List<Customer>> getAllCustomers() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_sampleCustomers);
  }

  /// Get customer by ID
  Future<Customer?> getCustomerById(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _sampleCustomers.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Search customers by name
  Future<List<Customer>> searchCustomers(String query) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (query.isEmpty) return List.from(_sampleCustomers);
    
    final lowerQuery = query.toLowerCase();
    return _sampleCustomers
        .where((c) => c.custName?.toLowerCase().contains(lowerQuery) ?? false)
        .toList();
  }

  /// Get active customers only
  Future<List<Customer>> getActiveCustomers() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _sampleCustomers.where((c) => c.custActive == true).toList();
  }

  /// Get customers with outstanding balance
  Future<List<Customer>> getCustomersWithBalance() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _sampleCustomers
        .where((c) => (c.custBalance ?? 0) > 0)
        .toList();
  }

  /// Get total outstanding balance
  Future<double> getTotalOutstandingBalance() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _sampleCustomers.fold<double>(
      0.0,
      (sum, customer) => sum + (customer.custBalance ?? 0),
    );
  }
}
