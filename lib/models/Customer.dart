// Model: Customer
// Source: %SUKKAH%\CUST.DAT
// Generated from Magic XPA

class Customer {
  // Primary key
  final int? id;

  // Data fields
  final String? custName; // Cust. Name
  final double? custIdAccount; // Cust. ID (Account)
  final bool? custActive; // Cust. Active
  final String? custAttention; // Cust. Attention
  final String? custAddress; // Cust. Address
  final String? custAddress2; // Cust. Address 2
  final String? custCity; // Cust. City
  final String? custState; // Cust. State
  final String? custZip; // Cust. Zip
  final String? custCountry; // Cust. Country
  final double? custGeocode; // Cust. Geocode
  final String? custArea; // Cust. Area
  final String? custPhone1; // Cust. Phone 1
  final String? custPhone2; // Cust. Phone 2
  final String? custFax; // Cust. Fax
  final String? custEmail1; // Cust. Email 1
  final String? custEmail2; // Cust. Email 2
  final String? custWeb1; // Cust. Web 1
  final String? custWeb2; // Cust. Web 2
  final String? custCustType; // Cust. Cust. Type
  final double? custBalance; // Cust. Balance
  final String? custTerms; // Cust. Terms
  final double? custCreditLimit; // Cust. Credit Limit
  final double? custDiscount; // Cust. Discount
  final DateTime? custDateOpen; // Cust. Date Open
  final String? custComment1; // Cust. Comment1
  final String? custDirection; // Cust. Direction
  final String? custStatMessage; // Cust. Stat. Message
  final DateTime? custDateCreate; // Cust. Date Create
  final DateTime? custTimeCreate; // CUST. TIME CREATE
  final String? custUserCreate; // Cust. User Create
  final DateTime? custDateModify; // Cust. Date Modify
  final DateTime? custTimeModify; // Cust. Time Modify
  final String? custUserModify; // Cust. User Modify

  // Audit fields
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? createdBy;
  final String? updatedBy;

  Customer({
    this.id,
    this.custName,
    this.custIdAccount,
    this.custActive,
    this.custAttention,
    this.custAddress,
    this.custAddress2,
    this.custCity,
    this.custState,
    this.custZip,
    this.custCountry,
    this.custGeocode,
    this.custArea,
    this.custPhone1,
    this.custPhone2,
    this.custFax,
    this.custEmail1,
    this.custEmail2,
    this.custWeb1,
    this.custWeb2,
    this.custCustType,
    this.custBalance,
    this.custTerms,
    this.custCreditLimit,
    this.custDiscount,
    this.custDateOpen,
    this.custComment1,
    this.custDirection,
    this.custStatMessage,
    this.custDateCreate,
    this.custTimeCreate,
    this.custUserCreate,
    this.custDateModify,
    this.custTimeModify,
    this.custUserModify,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
    this.updatedBy,
  });

  // Create from JSON (from Supabase)
  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['id'] as int?,
      custName: json['Cust_Name'] as String?,
      custIdAccount: json['Cust_ID_Account'] != null ? (json['Cust_ID_Account'] as num).toDouble() : null,
      custActive: json['Cust_Active'] as bool?,
      custAttention: json['Cust_Attention'] as String?,
      custAddress: json['Cust_Address'] as String?,
      custAddress2: json['Cust_Address_2'] as String?,
      custCity: json['Cust_City'] as String?,
      custState: json['Cust_State'] as String?,
      custZip: json['Cust_Zip'] as String?,
      custCountry: json['Cust_Country'] as String?,
      custGeocode: json['Cust_Geocode'] != null ? (json['Cust_Geocode'] as num).toDouble() : null,
      custArea: json['Cust_Area'] as String?,
      custPhone1: json['Cust_Phone_1'] as String?,
      custPhone2: json['Cust_Phone_2'] as String?,
      custFax: json['Cust_Fax'] as String?,
      custEmail1: json['Cust_Email_1'] as String?,
      custEmail2: json['Cust_Email_2'] as String?,
      custWeb1: json['Cust_Web_1'] as String?,
      custWeb2: json['Cust_Web_2'] as String?,
      custCustType: json['Cust_Cust_Type'] as String?,
      custBalance: json['Cust_Balance'] != null ? (json['Cust_Balance'] as num).toDouble() : null,
      custTerms: json['Cust_Terms'] as String?,
      custCreditLimit: json['Cust_Credit_Limit'] != null ? (json['Cust_Credit_Limit'] as num).toDouble() : null,
      custDiscount: json['Cust_Discount'] != null ? (json['Cust_Discount'] as num).toDouble() : null,
      custDateOpen: json['Cust_Date_Open'] != null ? DateTime.parse(json['Cust_Date_Open']) : null,
      custComment1: json['Cust_Comment1'] as String?,
      custDirection: json['Cust_Direction'] as String?,
      custStatMessage: json['Cust_Stat_Message'] as String?,
      custDateCreate: json['Cust_Date_Create'] != null ? DateTime.parse(json['Cust_Date_Create']) : null,
      custTimeCreate: json['CUST_TIME_CREATE'] != null ? DateTime.parse(json['CUST_TIME_CREATE']) : null,
      custUserCreate: json['Cust_User_Create'] as String?,
      custDateModify: json['Cust_Date_Modify'] != null ? DateTime.parse(json['Cust_Date_Modify']) : null,
      custTimeModify: json['Cust_Time_Modify'] != null ? DateTime.parse(json['Cust_Time_Modify']) : null,
      custUserModify: json['Cust_User_Modify'] as String?,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
      createdBy: json['created_by'] as String?,
      updatedBy: json['updated_by'] as String?,
    );
  }

  // Convert to JSON (for Supabase)
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (custName != null) 'Cust_Name': custName,
      if (custIdAccount != null) 'Cust_ID_Account': custIdAccount,
      if (custActive != null) 'Cust_Active': custActive,
      if (custAttention != null) 'Cust_Attention': custAttention,
      if (custAddress != null) 'Cust_Address': custAddress,
      if (custAddress2 != null) 'Cust_Address_2': custAddress2,
      if (custCity != null) 'Cust_City': custCity,
      if (custState != null) 'Cust_State': custState,
      if (custZip != null) 'Cust_Zip': custZip,
      if (custCountry != null) 'Cust_Country': custCountry,
      if (custGeocode != null) 'Cust_Geocode': custGeocode,
      if (custArea != null) 'Cust_Area': custArea,
      if (custPhone1 != null) 'Cust_Phone_1': custPhone1,
      if (custPhone2 != null) 'Cust_Phone_2': custPhone2,
      if (custFax != null) 'Cust_Fax': custFax,
      if (custEmail1 != null) 'Cust_Email_1': custEmail1,
      if (custEmail2 != null) 'Cust_Email_2': custEmail2,
      if (custWeb1 != null) 'Cust_Web_1': custWeb1,
      if (custWeb2 != null) 'Cust_Web_2': custWeb2,
      if (custCustType != null) 'Cust_Cust_Type': custCustType,
      if (custBalance != null) 'Cust_Balance': custBalance,
      if (custTerms != null) 'Cust_Terms': custTerms,
      if (custCreditLimit != null) 'Cust_Credit_Limit': custCreditLimit,
      if (custDiscount != null) 'Cust_Discount': custDiscount,
      if (custDateOpen != null) 'Cust_Date_Open': custDateOpen!.toIso8601String(),
      if (custComment1 != null) 'Cust_Comment1': custComment1,
      if (custDirection != null) 'Cust_Direction': custDirection,
      if (custStatMessage != null) 'Cust_Stat_Message': custStatMessage,
      if (custDateCreate != null) 'Cust_Date_Create': custDateCreate!.toIso8601String(),
      if (custTimeCreate != null) 'CUST_TIME_CREATE': custTimeCreate!.toIso8601String(),
      if (custUserCreate != null) 'Cust_User_Create': custUserCreate,
      if (custDateModify != null) 'Cust_Date_Modify': custDateModify!.toIso8601String(),
      if (custTimeModify != null) 'Cust_Time_Modify': custTimeModify!.toIso8601String(),
      if (custUserModify != null) 'Cust_User_Modify': custUserModify,
      if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updated_at': updatedAt!.toIso8601String(),
      if (createdBy != null) 'created_by': createdBy,
      if (updatedBy != null) 'updated_by': updatedBy,
    };
  }

  // Create a copy with updated fields
  Customer copyWith({
    int? id,
    String? custName,
    double? custIdAccount,
    bool? custActive,
    String? custAttention,
    String? custAddress,
    String? custAddress2,
    String? custCity,
    String? custState,
    String? custZip,
    String? custCountry,
    double? custGeocode,
    String? custArea,
    String? custPhone1,
    String? custPhone2,
    String? custFax,
    String? custEmail1,
    String? custEmail2,
    String? custWeb1,
    String? custWeb2,
    String? custCustType,
    double? custBalance,
    String? custTerms,
    double? custCreditLimit,
    double? custDiscount,
    DateTime? custDateOpen,
    String? custComment1,
    String? custDirection,
    String? custStatMessage,
    DateTime? custDateCreate,
    DateTime? custTimeCreate,
    String? custUserCreate,
    DateTime? custDateModify,
    DateTime? custTimeModify,
    String? custUserModify,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? createdBy,
    String? updatedBy,
  }) {
    return Customer(
      id: id ?? this.id,
      custName: custName ?? this.custName,
      custIdAccount: custIdAccount ?? this.custIdAccount,
      custActive: custActive ?? this.custActive,
      custAttention: custAttention ?? this.custAttention,
      custAddress: custAddress ?? this.custAddress,
      custAddress2: custAddress2 ?? this.custAddress2,
      custCity: custCity ?? this.custCity,
      custState: custState ?? this.custState,
      custZip: custZip ?? this.custZip,
      custCountry: custCountry ?? this.custCountry,
      custGeocode: custGeocode ?? this.custGeocode,
      custArea: custArea ?? this.custArea,
      custPhone1: custPhone1 ?? this.custPhone1,
      custPhone2: custPhone2 ?? this.custPhone2,
      custFax: custFax ?? this.custFax,
      custEmail1: custEmail1 ?? this.custEmail1,
      custEmail2: custEmail2 ?? this.custEmail2,
      custWeb1: custWeb1 ?? this.custWeb1,
      custWeb2: custWeb2 ?? this.custWeb2,
      custCustType: custCustType ?? this.custCustType,
      custBalance: custBalance ?? this.custBalance,
      custTerms: custTerms ?? this.custTerms,
      custCreditLimit: custCreditLimit ?? this.custCreditLimit,
      custDiscount: custDiscount ?? this.custDiscount,
      custDateOpen: custDateOpen ?? this.custDateOpen,
      custComment1: custComment1 ?? this.custComment1,
      custDirection: custDirection ?? this.custDirection,
      custStatMessage: custStatMessage ?? this.custStatMessage,
      custDateCreate: custDateCreate ?? this.custDateCreate,
      custTimeCreate: custTimeCreate ?? this.custTimeCreate,
      custUserCreate: custUserCreate ?? this.custUserCreate,
      custDateModify: custDateModify ?? this.custDateModify,
      custTimeModify: custTimeModify ?? this.custTimeModify,
      custUserModify: custUserModify ?? this.custUserModify,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }
}
