// Typed models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels (source of truth: @voxgig/apidef VALID_CANON).
// Do not edit by hand.
//
// The operation pipeline passes plain maps; these classes are the typed,
// convertible view: `BluefinPayconex.fromMap(ent.data())` / `model.toMap()`.

class Account {
  /// STRING
  String? id;

  Account({
    this.id,
  });

  factory Account.fromMap(Map<String, dynamic> m) => Account(
        id: m['id'] is String ? m['id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != id) {
      m['id'] = id;
    }
    return m;
  }
}

class AccountCreateData {
  /// STRING (required at the API)
  String? id;
  /// ANY
  dynamic cards;
  /// ANY
  dynamic enabled;
  /// ANY
  dynamic periodDate;
  /// ANY
  dynamic periodId;
  /// ANY
  dynamic responseFormat;
  /// ANY
  dynamic tokens;

  AccountCreateData({
    this.id,
    this.cards,
    this.enabled,
    this.periodDate,
    this.periodId,
    this.responseFormat,
    this.tokens,
  });

  factory AccountCreateData.fromMap(Map<String, dynamic> m) => AccountCreateData(
        id: m['id'] is String ? m['id'] : null,
        cards: m['cards'],
        enabled: m['enabled'],
        periodDate: m['periodDate'],
        periodId: m['periodId'],
        responseFormat: m['responseFormat'],
        tokens: m['tokens'],
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != id) {
      m['id'] = id;
    }
    if (null != cards) {
      m['cards'] = cards;
    }
    if (null != enabled) {
      m['enabled'] = enabled;
    }
    if (null != periodDate) {
      m['periodDate'] = periodDate;
    }
    if (null != periodId) {
      m['periodId'] = periodId;
    }
    if (null != responseFormat) {
      m['responseFormat'] = responseFormat;
    }
    if (null != tokens) {
      m['tokens'] = tokens;
    }
    return m;
  }
}

class AccountUpdaterScheduleWithResult {
  /// STRING (required at the API)
  String? createdAt;
  /// BOOLEAN (required at the API)
  bool? enabled;
  /// STRING
  String? expiry;
  /// STRING (required at the API)
  String? id;
  /// OBJECT
  Map<String, dynamic>? mostRecentUpdate;
  /// STRING (required at the API)
  String? token;
  /// STRING (required at the API)
  String? type;
  /// STRING (required at the API)
  String? updatedAt;

  AccountUpdaterScheduleWithResult({
    this.createdAt,
    this.enabled,
    this.expiry,
    this.id,
    this.mostRecentUpdate,
    this.token,
    this.type,
    this.updatedAt,
  });

  factory AccountUpdaterScheduleWithResult.fromMap(Map<String, dynamic> m) => AccountUpdaterScheduleWithResult(
        createdAt: m['createdAt'] is String ? m['createdAt'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        expiry: m['expiry'] is String ? m['expiry'] : null,
        id: m['id'] is String ? m['id'] : null,
        mostRecentUpdate: m['mostRecentUpdate'] is Map<String, dynamic> ? m['mostRecentUpdate'] : null,
        token: m['token'] is String ? m['token'] : null,
        type: m['type'] is String ? m['type'] : null,
        updatedAt: m['updatedAt'] is String ? m['updatedAt'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != createdAt) {
      m['createdAt'] = createdAt;
    }
    if (null != enabled) {
      m['enabled'] = enabled;
    }
    if (null != expiry) {
      m['expiry'] = expiry;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != mostRecentUpdate) {
      m['mostRecentUpdate'] = mostRecentUpdate;
    }
    if (null != token) {
      m['token'] = token;
    }
    if (null != type) {
      m['type'] = type;
    }
    if (null != updatedAt) {
      m['updatedAt'] = updatedAt;
    }
    return m;
  }
}

class AccountUpdaterScheduleWithResultListMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? schedule_id;

  AccountUpdaterScheduleWithResultListMatch({
    this.account_id,
    this.schedule_id,
  });

  factory AccountUpdaterScheduleWithResultListMatch.fromMap(Map<String, dynamic> m) => AccountUpdaterScheduleWithResultListMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        schedule_id: m['schedule_id'] is String ? m['schedule_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != schedule_id) {
      m['schedule_id'] = schedule_id;
    }
    return m;
  }
}

class AccountUpdaterSubscriptionWithResult {
  /// ARRAY
  List<dynamic>? account_updater_pan_updates;
  /// STRING
  String? createdAt;
  /// BOOLEAN
  bool? enabled;
  /// STRING
  String? id;
  /// STRING
  String? periodDate;
  /// STRING
  String? periodId;
  /// ARRAY
  List<dynamic>? records;
  /// STRING
  String? responseFormat;
  /// STRING
  String? templateRef;
  /// STRING
  String? updatedAt;

  AccountUpdaterSubscriptionWithResult({
    this.account_updater_pan_updates,
    this.createdAt,
    this.enabled,
    this.id,
    this.periodDate,
    this.periodId,
    this.records,
    this.responseFormat,
    this.templateRef,
    this.updatedAt,
  });

  factory AccountUpdaterSubscriptionWithResult.fromMap(Map<String, dynamic> m) => AccountUpdaterSubscriptionWithResult(
        account_updater_pan_updates: m['account_updater_pan_updates'] is List<dynamic> ? m['account_updater_pan_updates'] : null,
        createdAt: m['createdAt'] is String ? m['createdAt'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        id: m['id'] is String ? m['id'] : null,
        periodDate: m['periodDate'] is String ? m['periodDate'] : null,
        periodId: m['periodId'] is String ? m['periodId'] : null,
        records: m['records'] is List<dynamic> ? m['records'] : null,
        responseFormat: m['responseFormat'] is String ? m['responseFormat'] : null,
        templateRef: m['templateRef'] is String ? m['templateRef'] : null,
        updatedAt: m['updatedAt'] is String ? m['updatedAt'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_updater_pan_updates) {
      m['account_updater_pan_updates'] = account_updater_pan_updates;
    }
    if (null != createdAt) {
      m['createdAt'] = createdAt;
    }
    if (null != enabled) {
      m['enabled'] = enabled;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != periodDate) {
      m['periodDate'] = periodDate;
    }
    if (null != periodId) {
      m['periodId'] = periodId;
    }
    if (null != records) {
      m['records'] = records;
    }
    if (null != responseFormat) {
      m['responseFormat'] = responseFormat;
    }
    if (null != templateRef) {
      m['templateRef'] = templateRef;
    }
    if (null != updatedAt) {
      m['updatedAt'] = updatedAt;
    }
    return m;
  }
}

class AccountUpdaterSubscriptionWithResultCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? subscription_id;
  /// ARRAY
  List<dynamic>? account_updater_pan_updates;

  AccountUpdaterSubscriptionWithResultCreateData({
    this.account_id,
    this.subscription_id,
    this.account_updater_pan_updates,
  });

  factory AccountUpdaterSubscriptionWithResultCreateData.fromMap(Map<String, dynamic> m) => AccountUpdaterSubscriptionWithResultCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        subscription_id: m['subscription_id'] is String ? m['subscription_id'] : null,
        account_updater_pan_updates: m['account_updater_pan_updates'] is List<dynamic> ? m['account_updater_pan_updates'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != subscription_id) {
      m['subscription_id'] = subscription_id;
    }
    if (null != account_updater_pan_updates) {
      m['account_updater_pan_updates'] = account_updater_pan_updates;
    }
    return m;
  }
}

class AccountUpdaterUpdate {
  /// STRING
  String? accountUpdaterScheduleRecordId;
  /// STRING
  String? format;
  /// STRING
  String? id;
  /// STRING
  String? newExpiry;
  /// STRING
  String? newToken;
  /// STRING
  String? oldExpiry;
  /// STRING
  String? oldToken;
  /// ARRAY
  List<dynamic>? recurringSchedules;
  /// STRING
  String? status;
  /// STRING
  String? updateId;
  /// STRING
  String? updatedAt;

  AccountUpdaterUpdate({
    this.accountUpdaterScheduleRecordId,
    this.format,
    this.id,
    this.newExpiry,
    this.newToken,
    this.oldExpiry,
    this.oldToken,
    this.recurringSchedules,
    this.status,
    this.updateId,
    this.updatedAt,
  });

  factory AccountUpdaterUpdate.fromMap(Map<String, dynamic> m) => AccountUpdaterUpdate(
        accountUpdaterScheduleRecordId: m['accountUpdaterScheduleRecordId'] is String ? m['accountUpdaterScheduleRecordId'] : null,
        format: m['format'] is String ? m['format'] : null,
        id: m['id'] is String ? m['id'] : null,
        newExpiry: m['newExpiry'] is String ? m['newExpiry'] : null,
        newToken: m['newToken'] is String ? m['newToken'] : null,
        oldExpiry: m['oldExpiry'] is String ? m['oldExpiry'] : null,
        oldToken: m['oldToken'] is String ? m['oldToken'] : null,
        recurringSchedules: m['recurringSchedules'] is List<dynamic> ? m['recurringSchedules'] : null,
        status: m['status'] is String ? m['status'] : null,
        updateId: m['updateId'] is String ? m['updateId'] : null,
        updatedAt: m['updatedAt'] is String ? m['updatedAt'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != accountUpdaterScheduleRecordId) {
      m['accountUpdaterScheduleRecordId'] = accountUpdaterScheduleRecordId;
    }
    if (null != format) {
      m['format'] = format;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != newExpiry) {
      m['newExpiry'] = newExpiry;
    }
    if (null != newToken) {
      m['newToken'] = newToken;
    }
    if (null != oldExpiry) {
      m['oldExpiry'] = oldExpiry;
    }
    if (null != oldToken) {
      m['oldToken'] = oldToken;
    }
    if (null != recurringSchedules) {
      m['recurringSchedules'] = recurringSchedules;
    }
    if (null != status) {
      m['status'] = status;
    }
    if (null != updateId) {
      m['updateId'] = updateId;
    }
    if (null != updatedAt) {
      m['updatedAt'] = updatedAt;
    }
    return m;
  }
}

class AccountUpdaterUpdateListMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? update_id;

  AccountUpdaterUpdateListMatch({
    this.account_id,
    this.update_id,
  });

  factory AccountUpdaterUpdateListMatch.fromMap(Map<String, dynamic> m) => AccountUpdaterUpdateListMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        update_id: m['update_id'] is String ? m['update_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != update_id) {
      m['update_id'] = update_id;
    }
    return m;
  }
}

class ApiKey {
  /// ARRAY
  List<dynamic>? accounts;
  /// BOOLEAN
  bool? enabled;
  /// STRING
  String? expiresAt;
  /// STRING
  String? expiresIn;
  /// STRING
  String? id;
  /// STRING
  String? label;
  /// ARRAY
  List<dynamic>? methods;
  /// ARRAY
  List<dynamic>? scopes;
  /// STRING
  String? secret;

  ApiKey({
    this.accounts,
    this.enabled,
    this.expiresAt,
    this.expiresIn,
    this.id,
    this.label,
    this.methods,
    this.scopes,
    this.secret,
  });

  factory ApiKey.fromMap(Map<String, dynamic> m) => ApiKey(
        accounts: m['accounts'] is List<dynamic> ? m['accounts'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        expiresAt: m['expiresAt'] is String ? m['expiresAt'] : null,
        expiresIn: m['expiresIn'] is String ? m['expiresIn'] : null,
        id: m['id'] is String ? m['id'] : null,
        label: m['label'] is String ? m['label'] : null,
        methods: m['methods'] is List<dynamic> ? m['methods'] : null,
        scopes: m['scopes'] is List<dynamic> ? m['scopes'] : null,
        secret: m['secret'] is String ? m['secret'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != accounts) {
      m['accounts'] = accounts;
    }
    if (null != enabled) {
      m['enabled'] = enabled;
    }
    if (null != expiresAt) {
      m['expiresAt'] = expiresAt;
    }
    if (null != expiresIn) {
      m['expiresIn'] = expiresIn;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != label) {
      m['label'] = label;
    }
    if (null != methods) {
      m['methods'] = methods;
    }
    if (null != scopes) {
      m['scopes'] = scopes;
    }
    if (null != secret) {
      m['secret'] = secret;
    }
    return m;
  }
}

class ApiKeyLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;

  ApiKeyLoadMatch({
    this.account_id,
    this.id,
  });

  factory ApiKeyLoadMatch.fromMap(Map<String, dynamic> m) => ApiKeyLoadMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    return m;
  }
}

class ApiKeyListMatch {
  /// STRING (required at the API)
  String? account_id;
  /// INTEGER
  int? limit;
  /// INTEGER
  int? page;
  /// STRING
  String? query;

  ApiKeyListMatch({
    this.account_id,
    this.limit,
    this.page,
    this.query,
  });

  factory ApiKeyListMatch.fromMap(Map<String, dynamic> m) => ApiKeyListMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        limit: m['limit'] is int ? m['limit'] : null,
        page: m['page'] is int ? m['page'] : null,
        query: m['query'] is String ? m['query'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != limit) {
      m['limit'] = limit;
    }
    if (null != page) {
      m['page'] = page;
    }
    if (null != query) {
      m['query'] = query;
    }
    return m;
  }
}

class ApiKeyCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// ARRAY
  List<dynamic>? accounts;
  /// BOOLEAN
  bool? enabled;
  /// STRING
  String? expiresAt;
  /// STRING
  String? expiresIn;
  /// STRING (required at the API)
  String? label;
  /// ARRAY
  List<dynamic>? methods;
  /// ARRAY (required at the API)
  List<dynamic>? scopes;

  ApiKeyCreateData({
    this.account_id,
    this.accounts,
    this.enabled,
    this.expiresAt,
    this.expiresIn,
    this.label,
    this.methods,
    this.scopes,
  });

  factory ApiKeyCreateData.fromMap(Map<String, dynamic> m) => ApiKeyCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        accounts: m['accounts'] is List<dynamic> ? m['accounts'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        expiresAt: m['expiresAt'] is String ? m['expiresAt'] : null,
        expiresIn: m['expiresIn'] is String ? m['expiresIn'] : null,
        label: m['label'] is String ? m['label'] : null,
        methods: m['methods'] is List<dynamic> ? m['methods'] : null,
        scopes: m['scopes'] is List<dynamic> ? m['scopes'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != accounts) {
      m['accounts'] = accounts;
    }
    if (null != enabled) {
      m['enabled'] = enabled;
    }
    if (null != expiresAt) {
      m['expiresAt'] = expiresAt;
    }
    if (null != expiresIn) {
      m['expiresIn'] = expiresIn;
    }
    if (null != label) {
      m['label'] = label;
    }
    if (null != methods) {
      m['methods'] = methods;
    }
    if (null != scopes) {
      m['scopes'] = scopes;
    }
    return m;
  }
}

class ApiKeyUpdateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;
  /// ARRAY
  List<dynamic>? accounts;
  /// BOOLEAN
  bool? enabled;
  /// STRING
  String? expiresAt;
  /// STRING
  String? expiresIn;
  /// STRING
  String? label;
  /// ARRAY
  List<dynamic>? methods;
  /// ARRAY
  List<dynamic>? scopes;

  ApiKeyUpdateData({
    this.account_id,
    this.id,
    this.accounts,
    this.enabled,
    this.expiresAt,
    this.expiresIn,
    this.label,
    this.methods,
    this.scopes,
  });

  factory ApiKeyUpdateData.fromMap(Map<String, dynamic> m) => ApiKeyUpdateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
        accounts: m['accounts'] is List<dynamic> ? m['accounts'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        expiresAt: m['expiresAt'] is String ? m['expiresAt'] : null,
        expiresIn: m['expiresIn'] is String ? m['expiresIn'] : null,
        label: m['label'] is String ? m['label'] : null,
        methods: m['methods'] is List<dynamic> ? m['methods'] : null,
        scopes: m['scopes'] is List<dynamic> ? m['scopes'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != accounts) {
      m['accounts'] = accounts;
    }
    if (null != enabled) {
      m['enabled'] = enabled;
    }
    if (null != expiresAt) {
      m['expiresAt'] = expiresAt;
    }
    if (null != expiresIn) {
      m['expiresIn'] = expiresIn;
    }
    if (null != label) {
      m['label'] = label;
    }
    if (null != methods) {
      m['methods'] = methods;
    }
    if (null != scopes) {
      m['scopes'] = scopes;
    }
    return m;
  }
}

class ApiKeyRemoveMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;

  ApiKeyRemoveMatch({
    this.account_id,
    this.id,
  });

  factory ApiKeyRemoveMatch.fromMap(Map<String, dynamic> m) => ApiKeyRemoveMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    return m;
  }
}

class ApiKeyScope {
  /// STRING
  String? category;
  /// STRING
  String? description;
  /// BOOLEAN
  bool? enabled;
  /// INTEGER
  int? level;
  /// STRING
  String? scope;

  ApiKeyScope({
    this.category,
    this.description,
    this.enabled,
    this.level,
    this.scope,
  });

  factory ApiKeyScope.fromMap(Map<String, dynamic> m) => ApiKeyScope(
        category: m['category'] is String ? m['category'] : null,
        description: m['description'] is String ? m['description'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        level: m['level'] is int ? m['level'] : null,
        scope: m['scope'] is String ? m['scope'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != category) {
      m['category'] = category;
    }
    if (null != description) {
      m['description'] = description;
    }
    if (null != enabled) {
      m['enabled'] = enabled;
    }
    if (null != level) {
      m['level'] = level;
    }
    if (null != scope) {
      m['scope'] = scope;
    }
    return m;
  }
}

class ApiKeyScopeListMatch {
  /// STRING
  String? category;
  /// STRING
  String? description;
  /// BOOLEAN
  bool? enabled;
  /// INTEGER
  int? level;
  /// STRING
  String? scope;

  ApiKeyScopeListMatch({
    this.category,
    this.description,
    this.enabled,
    this.level,
    this.scope,
  });

  factory ApiKeyScopeListMatch.fromMap(Map<String, dynamic> m) => ApiKeyScopeListMatch(
        category: m['category'] is String ? m['category'] : null,
        description: m['description'] is String ? m['description'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        level: m['level'] is int ? m['level'] : null,
        scope: m['scope'] is String ? m['scope'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != category) {
      m['category'] = category;
    }
    if (null != description) {
      m['description'] = description;
    }
    if (null != enabled) {
      m['enabled'] = enabled;
    }
    if (null != level) {
      m['level'] = level;
    }
    if (null != scope) {
      m['scope'] = scope;
    }
    return m;
  }
}

class ApplePayMerchantDetail {
  /// ARRAY (required at the API)
  List<dynamic>? domains;
  /// STRING (required at the API)
  String? merchantUrl;
  /// STRING
  String? partnerMerchantName;
  /// STRING (required at the API)
  String? payconexAccountId;

  ApplePayMerchantDetail({
    this.domains,
    this.merchantUrl,
    this.partnerMerchantName,
    this.payconexAccountId,
  });

  factory ApplePayMerchantDetail.fromMap(Map<String, dynamic> m) => ApplePayMerchantDetail(
        domains: m['domains'] is List<dynamic> ? m['domains'] : null,
        merchantUrl: m['merchantUrl'] is String ? m['merchantUrl'] : null,
        partnerMerchantName: m['partnerMerchantName'] is String ? m['partnerMerchantName'] : null,
        payconexAccountId: m['payconexAccountId'] is String ? m['payconexAccountId'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != domains) {
      m['domains'] = domains;
    }
    if (null != merchantUrl) {
      m['merchantUrl'] = merchantUrl;
    }
    if (null != partnerMerchantName) {
      m['partnerMerchantName'] = partnerMerchantName;
    }
    if (null != payconexAccountId) {
      m['payconexAccountId'] = payconexAccountId;
    }
    return m;
  }
}

class ApplePayMerchantDetailLoadMatch {
  /// INTEGER (required at the API)
  int? account_id;

  ApplePayMerchantDetailLoadMatch({
    this.account_id,
  });

  factory ApplePayMerchantDetailLoadMatch.fromMap(Map<String, dynamic> m) => ApplePayMerchantDetailLoadMatch(
        account_id: m['account_id'] is int ? m['account_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    return m;
  }
}

class ApplePayMerchantDetailCreateData {
  /// INTEGER (required at the API)
  int? account_id;
  /// ARRAY (required at the API)
  List<dynamic>? domains;
  /// STRING
  String? merchantUrl;

  ApplePayMerchantDetailCreateData({
    this.account_id,
    this.domains,
    this.merchantUrl,
  });

  factory ApplePayMerchantDetailCreateData.fromMap(Map<String, dynamic> m) => ApplePayMerchantDetailCreateData(
        account_id: m['account_id'] is int ? m['account_id'] : null,
        domains: m['domains'] is List<dynamic> ? m['domains'] : null,
        merchantUrl: m['merchantUrl'] is String ? m['merchantUrl'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != domains) {
      m['domains'] = domains;
    }
    if (null != merchantUrl) {
      m['merchantUrl'] = merchantUrl;
    }
    return m;
  }
}

class ApplePaySession {
  /// STRING
  String? displayName;
  /// STRING
  String? display_name;
  /// STRING
  String? domainName;
  /// INTEGER
  int? epochTimestamp;
  /// INTEGER
  int? expiresAt;
  /// STRING
  String? merchantIdentifier;
  /// STRING
  String? merchantSessionIdentifier;
  /// INTEGER
  int? nonce;
  /// STRING
  String? operationalAnalyticsIdentifier;
  /// STRING (required at the API)
  String? referrer;
  /// INTEGER
  int? retries;
  /// STRING
  String? signature;

  ApplePaySession({
    this.displayName,
    this.display_name,
    this.domainName,
    this.epochTimestamp,
    this.expiresAt,
    this.merchantIdentifier,
    this.merchantSessionIdentifier,
    this.nonce,
    this.operationalAnalyticsIdentifier,
    this.referrer,
    this.retries,
    this.signature,
  });

  factory ApplePaySession.fromMap(Map<String, dynamic> m) => ApplePaySession(
        displayName: m['displayName'] is String ? m['displayName'] : null,
        display_name: m['display_name'] is String ? m['display_name'] : null,
        domainName: m['domainName'] is String ? m['domainName'] : null,
        epochTimestamp: m['epochTimestamp'] is int ? m['epochTimestamp'] : null,
        expiresAt: m['expiresAt'] is int ? m['expiresAt'] : null,
        merchantIdentifier: m['merchantIdentifier'] is String ? m['merchantIdentifier'] : null,
        merchantSessionIdentifier: m['merchantSessionIdentifier'] is String ? m['merchantSessionIdentifier'] : null,
        nonce: m['nonce'] is int ? m['nonce'] : null,
        operationalAnalyticsIdentifier: m['operationalAnalyticsIdentifier'] is String ? m['operationalAnalyticsIdentifier'] : null,
        referrer: m['referrer'] is String ? m['referrer'] : null,
        retries: m['retries'] is int ? m['retries'] : null,
        signature: m['signature'] is String ? m['signature'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != displayName) {
      m['displayName'] = displayName;
    }
    if (null != display_name) {
      m['display_name'] = display_name;
    }
    if (null != domainName) {
      m['domainName'] = domainName;
    }
    if (null != epochTimestamp) {
      m['epochTimestamp'] = epochTimestamp;
    }
    if (null != expiresAt) {
      m['expiresAt'] = expiresAt;
    }
    if (null != merchantIdentifier) {
      m['merchantIdentifier'] = merchantIdentifier;
    }
    if (null != merchantSessionIdentifier) {
      m['merchantSessionIdentifier'] = merchantSessionIdentifier;
    }
    if (null != nonce) {
      m['nonce'] = nonce;
    }
    if (null != operationalAnalyticsIdentifier) {
      m['operationalAnalyticsIdentifier'] = operationalAnalyticsIdentifier;
    }
    if (null != referrer) {
      m['referrer'] = referrer;
    }
    if (null != retries) {
      m['retries'] = retries;
    }
    if (null != signature) {
      m['signature'] = signature;
    }
    return m;
  }
}

class ApplePaySessionCreateData {
  /// INTEGER (required at the API)
  int? account_id;
  /// STRING
  String? display_name;
  /// STRING (required at the API)
  String? referrer;

  ApplePaySessionCreateData({
    this.account_id,
    this.display_name,
    this.referrer,
  });

  factory ApplePaySessionCreateData.fromMap(Map<String, dynamic> m) => ApplePaySessionCreateData(
        account_id: m['account_id'] is int ? m['account_id'] : null,
        display_name: m['display_name'] is String ? m['display_name'] : null,
        referrer: m['referrer'] is String ? m['referrer'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != display_name) {
      m['display_name'] = display_name;
    }
    if (null != referrer) {
      m['referrer'] = referrer;
    }
    return m;
  }
}

class DynamicDescriptor {
  /// STRING
  String? city;
  /// STRING
  String? descriptor;
  /// STRING
  String? id;
  /// STRING
  String? name;
  /// STRING
  String? state;

  DynamicDescriptor({
    this.city,
    this.descriptor,
    this.id,
    this.name,
    this.state,
  });

  factory DynamicDescriptor.fromMap(Map<String, dynamic> m) => DynamicDescriptor(
        city: m['city'] is String ? m['city'] : null,
        descriptor: m['descriptor'] is String ? m['descriptor'] : null,
        id: m['id'] is String ? m['id'] : null,
        name: m['name'] is String ? m['name'] : null,
        state: m['state'] is String ? m['state'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != city) {
      m['city'] = city;
    }
    if (null != descriptor) {
      m['descriptor'] = descriptor;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != name) {
      m['name'] = name;
    }
    if (null != state) {
      m['state'] = state;
    }
    return m;
  }
}

class DynamicDescriptorLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;

  DynamicDescriptorLoadMatch({
    this.account_id,
    this.id,
  });

  factory DynamicDescriptorLoadMatch.fromMap(Map<String, dynamic> m) => DynamicDescriptorLoadMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    return m;
  }
}

class DynamicDescriptorListMatch {
  /// STRING (required at the API)
  String? account_id;
  /// INTEGER
  int? limit;
  /// INTEGER
  int? page;
  /// STRING
  String? query;

  DynamicDescriptorListMatch({
    this.account_id,
    this.limit,
    this.page,
    this.query,
  });

  factory DynamicDescriptorListMatch.fromMap(Map<String, dynamic> m) => DynamicDescriptorListMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        limit: m['limit'] is int ? m['limit'] : null,
        page: m['page'] is int ? m['page'] : null,
        query: m['query'] is String ? m['query'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != limit) {
      m['limit'] = limit;
    }
    if (null != page) {
      m['page'] = page;
    }
    if (null != query) {
      m['query'] = query;
    }
    return m;
  }
}

class DynamicDescriptorCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? city;
  /// STRING (required at the API)
  String? descriptor;
  /// STRING (required at the API)
  String? name;
  /// STRING (required at the API)
  String? state;

  DynamicDescriptorCreateData({
    this.account_id,
    this.city,
    this.descriptor,
    this.name,
    this.state,
  });

  factory DynamicDescriptorCreateData.fromMap(Map<String, dynamic> m) => DynamicDescriptorCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        city: m['city'] is String ? m['city'] : null,
        descriptor: m['descriptor'] is String ? m['descriptor'] : null,
        name: m['name'] is String ? m['name'] : null,
        state: m['state'] is String ? m['state'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != city) {
      m['city'] = city;
    }
    if (null != descriptor) {
      m['descriptor'] = descriptor;
    }
    if (null != name) {
      m['name'] = name;
    }
    if (null != state) {
      m['state'] = state;
    }
    return m;
  }
}

class DynamicDescriptorUpdateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;
  /// STRING
  String? city;
  /// STRING
  String? descriptor;
  /// STRING
  String? name;
  /// STRING
  String? state;

  DynamicDescriptorUpdateData({
    this.account_id,
    this.id,
    this.city,
    this.descriptor,
    this.name,
    this.state,
  });

  factory DynamicDescriptorUpdateData.fromMap(Map<String, dynamic> m) => DynamicDescriptorUpdateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
        city: m['city'] is String ? m['city'] : null,
        descriptor: m['descriptor'] is String ? m['descriptor'] : null,
        name: m['name'] is String ? m['name'] : null,
        state: m['state'] is String ? m['state'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != city) {
      m['city'] = city;
    }
    if (null != descriptor) {
      m['descriptor'] = descriptor;
    }
    if (null != name) {
      m['name'] = name;
    }
    if (null != state) {
      m['state'] = state;
    }
    return m;
  }
}

class DynamicDescriptorRemoveMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;

  DynamicDescriptorRemoveMatch({
    this.account_id,
    this.id,
  });

  factory DynamicDescriptorRemoveMatch.fromMap(Map<String, dynamic> m) => DynamicDescriptorRemoveMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    return m;
  }
}

class Iframe {
  /// OBJECT
  Map<String, dynamic>? achSettings;
  /// ARRAY (required at the API)
  List<dynamic>? allowedParentDomains;
  /// ARRAY (required at the API)
  List<dynamic>? allowedPaymentMethods;
  /// OBJECT
  Map<String, dynamic>? cardSettings;
  /// OBJECT
  Map<String, dynamic>? clickToPaySettings;
  /// STRING
  String? currency;
  /// STRING
  String? id;
  /// STRING (required at the API)
  String? label;
  /// STRING
  String? language;
  /// NUMBER
  num? timeout;

  Iframe({
    this.achSettings,
    this.allowedParentDomains,
    this.allowedPaymentMethods,
    this.cardSettings,
    this.clickToPaySettings,
    this.currency,
    this.id,
    this.label,
    this.language,
    this.timeout,
  });

  factory Iframe.fromMap(Map<String, dynamic> m) => Iframe(
        achSettings: m['achSettings'] is Map<String, dynamic> ? m['achSettings'] : null,
        allowedParentDomains: m['allowedParentDomains'] is List<dynamic> ? m['allowedParentDomains'] : null,
        allowedPaymentMethods: m['allowedPaymentMethods'] is List<dynamic> ? m['allowedPaymentMethods'] : null,
        cardSettings: m['cardSettings'] is Map<String, dynamic> ? m['cardSettings'] : null,
        clickToPaySettings: m['clickToPaySettings'] is Map<String, dynamic> ? m['clickToPaySettings'] : null,
        currency: m['currency'] is String ? m['currency'] : null,
        id: m['id'] is String ? m['id'] : null,
        label: m['label'] is String ? m['label'] : null,
        language: m['language'] is String ? m['language'] : null,
        timeout: m['timeout'] is num ? m['timeout'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != achSettings) {
      m['achSettings'] = achSettings;
    }
    if (null != allowedParentDomains) {
      m['allowedParentDomains'] = allowedParentDomains;
    }
    if (null != allowedPaymentMethods) {
      m['allowedPaymentMethods'] = allowedPaymentMethods;
    }
    if (null != cardSettings) {
      m['cardSettings'] = cardSettings;
    }
    if (null != clickToPaySettings) {
      m['clickToPaySettings'] = clickToPaySettings;
    }
    if (null != currency) {
      m['currency'] = currency;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != label) {
      m['label'] = label;
    }
    if (null != language) {
      m['language'] = language;
    }
    if (null != timeout) {
      m['timeout'] = timeout;
    }
    return m;
  }
}

class IframeLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? iframe_id;

  IframeLoadMatch({
    this.account_id,
    this.iframe_id,
  });

  factory IframeLoadMatch.fromMap(Map<String, dynamic> m) => IframeLoadMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        iframe_id: m['iframe_id'] is String ? m['iframe_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != iframe_id) {
      m['iframe_id'] = iframe_id;
    }
    return m;
  }
}

class IframeListMatch {
  /// STRING (required at the API)
  String? account_id;

  IframeListMatch({
    this.account_id,
  });

  factory IframeListMatch.fromMap(Map<String, dynamic> m) => IframeListMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    return m;
  }
}

class IframeCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// OBJECT
  Map<String, dynamic>? achSettings;
  /// ARRAY (required at the API)
  List<dynamic>? allowedParentDomains;
  /// ARRAY (required at the API)
  List<dynamic>? allowedPaymentMethods;
  /// OBJECT
  Map<String, dynamic>? cardSettings;
  /// OBJECT
  Map<String, dynamic>? clickToPaySettings;
  /// STRING
  String? currency;
  /// STRING (required at the API)
  String? label;
  /// STRING
  String? language;
  /// NUMBER
  num? timeout;

  IframeCreateData({
    this.account_id,
    this.achSettings,
    this.allowedParentDomains,
    this.allowedPaymentMethods,
    this.cardSettings,
    this.clickToPaySettings,
    this.currency,
    this.label,
    this.language,
    this.timeout,
  });

  factory IframeCreateData.fromMap(Map<String, dynamic> m) => IframeCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        achSettings: m['achSettings'] is Map<String, dynamic> ? m['achSettings'] : null,
        allowedParentDomains: m['allowedParentDomains'] is List<dynamic> ? m['allowedParentDomains'] : null,
        allowedPaymentMethods: m['allowedPaymentMethods'] is List<dynamic> ? m['allowedPaymentMethods'] : null,
        cardSettings: m['cardSettings'] is Map<String, dynamic> ? m['cardSettings'] : null,
        clickToPaySettings: m['clickToPaySettings'] is Map<String, dynamic> ? m['clickToPaySettings'] : null,
        currency: m['currency'] is String ? m['currency'] : null,
        label: m['label'] is String ? m['label'] : null,
        language: m['language'] is String ? m['language'] : null,
        timeout: m['timeout'] is num ? m['timeout'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != achSettings) {
      m['achSettings'] = achSettings;
    }
    if (null != allowedParentDomains) {
      m['allowedParentDomains'] = allowedParentDomains;
    }
    if (null != allowedPaymentMethods) {
      m['allowedPaymentMethods'] = allowedPaymentMethods;
    }
    if (null != cardSettings) {
      m['cardSettings'] = cardSettings;
    }
    if (null != clickToPaySettings) {
      m['clickToPaySettings'] = clickToPaySettings;
    }
    if (null != currency) {
      m['currency'] = currency;
    }
    if (null != label) {
      m['label'] = label;
    }
    if (null != language) {
      m['language'] = language;
    }
    if (null != timeout) {
      m['timeout'] = timeout;
    }
    return m;
  }
}

class IframeUpdateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? iframe_id;
  /// OBJECT
  Map<String, dynamic>? achSettings;
  /// ARRAY
  List<dynamic>? allowedParentDomains;
  /// ARRAY
  List<dynamic>? allowedPaymentMethods;
  /// OBJECT
  Map<String, dynamic>? cardSettings;
  /// OBJECT
  Map<String, dynamic>? clickToPaySettings;
  /// STRING
  String? currency;
  /// STRING
  String? label;
  /// STRING
  String? language;
  /// NUMBER
  num? timeout;

  IframeUpdateData({
    this.account_id,
    this.iframe_id,
    this.achSettings,
    this.allowedParentDomains,
    this.allowedPaymentMethods,
    this.cardSettings,
    this.clickToPaySettings,
    this.currency,
    this.label,
    this.language,
    this.timeout,
  });

  factory IframeUpdateData.fromMap(Map<String, dynamic> m) => IframeUpdateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        iframe_id: m['iframe_id'] is String ? m['iframe_id'] : null,
        achSettings: m['achSettings'] is Map<String, dynamic> ? m['achSettings'] : null,
        allowedParentDomains: m['allowedParentDomains'] is List<dynamic> ? m['allowedParentDomains'] : null,
        allowedPaymentMethods: m['allowedPaymentMethods'] is List<dynamic> ? m['allowedPaymentMethods'] : null,
        cardSettings: m['cardSettings'] is Map<String, dynamic> ? m['cardSettings'] : null,
        clickToPaySettings: m['clickToPaySettings'] is Map<String, dynamic> ? m['clickToPaySettings'] : null,
        currency: m['currency'] is String ? m['currency'] : null,
        label: m['label'] is String ? m['label'] : null,
        language: m['language'] is String ? m['language'] : null,
        timeout: m['timeout'] is num ? m['timeout'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != iframe_id) {
      m['iframe_id'] = iframe_id;
    }
    if (null != achSettings) {
      m['achSettings'] = achSettings;
    }
    if (null != allowedParentDomains) {
      m['allowedParentDomains'] = allowedParentDomains;
    }
    if (null != allowedPaymentMethods) {
      m['allowedPaymentMethods'] = allowedPaymentMethods;
    }
    if (null != cardSettings) {
      m['cardSettings'] = cardSettings;
    }
    if (null != clickToPaySettings) {
      m['clickToPaySettings'] = clickToPaySettings;
    }
    if (null != currency) {
      m['currency'] = currency;
    }
    if (null != label) {
      m['label'] = label;
    }
    if (null != language) {
      m['language'] = language;
    }
    if (null != timeout) {
      m['timeout'] = timeout;
    }
    return m;
  }
}

class IframeRemoveMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? iframe_id;

  IframeRemoveMatch({
    this.account_id,
    this.iframe_id,
  });

  factory IframeRemoveMatch.fromMap(Map<String, dynamic> m) => IframeRemoveMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        iframe_id: m['iframe_id'] is String ? m['iframe_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != iframe_id) {
      m['iframe_id'] = iframe_id;
    }
    return m;
  }
}

class IframeInstance {
  /// STRING
  String? amount;
  /// STRING
  String? currency;
  /// OBJECT
  Map<String, dynamic>? customer;
  /// STRING
  String? id;
  /// BOOLEAN
  bool? initializeTransaction;
  /// STRING (required at the API)
  String? label;
  /// STRING
  String? language;
  /// STRING
  String? reference;
  /// NUMBER
  num? timeout;
  /// ARRAY
  List<dynamic>? tokens;

  IframeInstance({
    this.amount,
    this.currency,
    this.customer,
    this.id,
    this.initializeTransaction,
    this.label,
    this.language,
    this.reference,
    this.timeout,
    this.tokens,
  });

  factory IframeInstance.fromMap(Map<String, dynamic> m) => IframeInstance(
        amount: m['amount'] is String ? m['amount'] : null,
        currency: m['currency'] is String ? m['currency'] : null,
        customer: m['customer'] is Map<String, dynamic> ? m['customer'] : null,
        id: m['id'] is String ? m['id'] : null,
        initializeTransaction: m['initializeTransaction'] is bool ? m['initializeTransaction'] : null,
        label: m['label'] is String ? m['label'] : null,
        language: m['language'] is String ? m['language'] : null,
        reference: m['reference'] is String ? m['reference'] : null,
        timeout: m['timeout'] is num ? m['timeout'] : null,
        tokens: m['tokens'] is List<dynamic> ? m['tokens'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != amount) {
      m['amount'] = amount;
    }
    if (null != currency) {
      m['currency'] = currency;
    }
    if (null != customer) {
      m['customer'] = customer;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != initializeTransaction) {
      m['initializeTransaction'] = initializeTransaction;
    }
    if (null != label) {
      m['label'] = label;
    }
    if (null != language) {
      m['language'] = language;
    }
    if (null != reference) {
      m['reference'] = reference;
    }
    if (null != timeout) {
      m['timeout'] = timeout;
    }
    if (null != tokens) {
      m['tokens'] = tokens;
    }
    return m;
  }
}

class IframeInstanceLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;
  /// STRING (required at the API)
  String? payment_iframe_id;

  IframeInstanceLoadMatch({
    this.account_id,
    this.id,
    this.payment_iframe_id,
  });

  factory IframeInstanceLoadMatch.fromMap(Map<String, dynamic> m) => IframeInstanceLoadMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
        payment_iframe_id: m['payment_iframe_id'] is String ? m['payment_iframe_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != payment_iframe_id) {
      m['payment_iframe_id'] = payment_iframe_id;
    }
    return m;
  }
}

class IframeInstanceCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? payment_iframe_id;
  /// STRING
  String? amount;
  /// STRING
  String? currency;
  /// OBJECT
  Map<String, dynamic>? customer;
  /// BOOLEAN
  bool? initializeTransaction;
  /// STRING (required at the API)
  String? label;
  /// STRING
  String? language;
  /// STRING
  String? reference;
  /// NUMBER
  num? timeout;
  /// ARRAY
  List<dynamic>? tokens;

  IframeInstanceCreateData({
    this.account_id,
    this.payment_iframe_id,
    this.amount,
    this.currency,
    this.customer,
    this.initializeTransaction,
    this.label,
    this.language,
    this.reference,
    this.timeout,
    this.tokens,
  });

  factory IframeInstanceCreateData.fromMap(Map<String, dynamic> m) => IframeInstanceCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        payment_iframe_id: m['payment_iframe_id'] is String ? m['payment_iframe_id'] : null,
        amount: m['amount'] is String ? m['amount'] : null,
        currency: m['currency'] is String ? m['currency'] : null,
        customer: m['customer'] is Map<String, dynamic> ? m['customer'] : null,
        initializeTransaction: m['initializeTransaction'] is bool ? m['initializeTransaction'] : null,
        label: m['label'] is String ? m['label'] : null,
        language: m['language'] is String ? m['language'] : null,
        reference: m['reference'] is String ? m['reference'] : null,
        timeout: m['timeout'] is num ? m['timeout'] : null,
        tokens: m['tokens'] is List<dynamic> ? m['tokens'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != payment_iframe_id) {
      m['payment_iframe_id'] = payment_iframe_id;
    }
    if (null != amount) {
      m['amount'] = amount;
    }
    if (null != currency) {
      m['currency'] = currency;
    }
    if (null != customer) {
      m['customer'] = customer;
    }
    if (null != initializeTransaction) {
      m['initializeTransaction'] = initializeTransaction;
    }
    if (null != label) {
      m['label'] = label;
    }
    if (null != language) {
      m['language'] = language;
    }
    if (null != reference) {
      m['reference'] = reference;
    }
    if (null != timeout) {
      m['timeout'] = timeout;
    }
    if (null != tokens) {
      m['tokens'] = tokens;
    }
    return m;
  }
}

class N3D {
  N3D();

  factory N3D.fromMap(Map<String, dynamic> m) => N3D();

  Map<String, dynamic> toMap() => <String, dynamic>{};
}

class N3DLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? resource_id;

  N3DLoadMatch({
    this.account_id,
    this.resource_id,
  });

  factory N3DLoadMatch.fromMap(Map<String, dynamic> m) => N3DLoadMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        resource_id: m['resource_id'] is String ? m['resource_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != resource_id) {
      m['resource_id'] = resource_id;
    }
    return m;
  }
}

class Record {
  /// STRING
  String? id;

  Record({
    this.id,
  });

  factory Record.fromMap(Map<String, dynamic> m) => Record(
        id: m['id'] is String ? m['id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != id) {
      m['id'] = id;
    }
    return m;
  }
}

class RecordRemoveMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;
  /// STRING (required at the API)
  String? subscription_id;

  RecordRemoveMatch({
    this.account_id,
    this.id,
    this.subscription_id,
  });

  factory RecordRemoveMatch.fromMap(Map<String, dynamic> m) => RecordRemoveMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
        subscription_id: m['subscription_id'] is String ? m['subscription_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != subscription_id) {
      m['subscription_id'] = subscription_id;
    }
    return m;
  }
}

class Subscription {
  /// STRING
  String? createdAt;
  /// BOOLEAN
  bool? enabled;
  /// STRING
  String? id;
  /// STRING
  String? periodDate;
  /// STRING
  String? periodId;
  /// ARRAY
  List<dynamic>? records;
  /// STRING
  String? responseFormat;
  /// STRING
  String? templateRef;
  /// STRING
  String? updatedAt;

  Subscription({
    this.createdAt,
    this.enabled,
    this.id,
    this.periodDate,
    this.periodId,
    this.records,
    this.responseFormat,
    this.templateRef,
    this.updatedAt,
  });

  factory Subscription.fromMap(Map<String, dynamic> m) => Subscription(
        createdAt: m['createdAt'] is String ? m['createdAt'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        id: m['id'] is String ? m['id'] : null,
        periodDate: m['periodDate'] is String ? m['periodDate'] : null,
        periodId: m['periodId'] is String ? m['periodId'] : null,
        records: m['records'] is List<dynamic> ? m['records'] : null,
        responseFormat: m['responseFormat'] is String ? m['responseFormat'] : null,
        templateRef: m['templateRef'] is String ? m['templateRef'] : null,
        updatedAt: m['updatedAt'] is String ? m['updatedAt'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != createdAt) {
      m['createdAt'] = createdAt;
    }
    if (null != enabled) {
      m['enabled'] = enabled;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != periodDate) {
      m['periodDate'] = periodDate;
    }
    if (null != periodId) {
      m['periodId'] = periodId;
    }
    if (null != records) {
      m['records'] = records;
    }
    if (null != responseFormat) {
      m['responseFormat'] = responseFormat;
    }
    if (null != templateRef) {
      m['templateRef'] = templateRef;
    }
    if (null != updatedAt) {
      m['updatedAt'] = updatedAt;
    }
    return m;
  }
}

class SubscriptionLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;

  SubscriptionLoadMatch({
    this.account_id,
    this.id,
  });

  factory SubscriptionLoadMatch.fromMap(Map<String, dynamic> m) => SubscriptionLoadMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    return m;
  }
}

class SubscriptionUpdateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;
  /// BOOLEAN
  bool? enabled;
  /// STRING
  String? periodDate;
  /// STRING
  String? periodId;
  /// STRING
  String? responseFormat;

  SubscriptionUpdateData({
    this.account_id,
    this.id,
    this.enabled,
    this.periodDate,
    this.periodId,
    this.responseFormat,
  });

  factory SubscriptionUpdateData.fromMap(Map<String, dynamic> m) => SubscriptionUpdateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        periodDate: m['periodDate'] is String ? m['periodDate'] : null,
        periodId: m['periodId'] is String ? m['periodId'] : null,
        responseFormat: m['responseFormat'] is String ? m['responseFormat'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != enabled) {
      m['enabled'] = enabled;
    }
    if (null != periodDate) {
      m['periodDate'] = periodDate;
    }
    if (null != periodId) {
      m['periodId'] = periodId;
    }
    if (null != responseFormat) {
      m['responseFormat'] = responseFormat;
    }
    return m;
  }
}

class SubscriptionRemoveMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;

  SubscriptionRemoveMatch({
    this.account_id,
    this.id,
  });

  factory SubscriptionRemoveMatch.fromMap(Map<String, dynamic> m) => SubscriptionRemoveMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    return m;
  }
}

class ThreeDSecureBrowserAuthenticate {
  /// OBJECT
  Map<String, dynamic>? browser;
  /// OBJECT
  Map<String, dynamic>? card;
  /// OBJECT
  Map<String, dynamic>? challenge;
  /// ONE,OBJECT,NULL
  dynamic customer;
  /// OBJECT
  Map<String, dynamic>? purchase;
  /// STRING
  String? serverTransactionID;
  /// OBJECT
  Map<String, dynamic>? shipping;
  /// STRING
  String? status;
  /// STRING
  String? threeDSecureChallengeIndicator;
  /// STRING
  String? threeDSecureId;
  /// OBJECT
  Map<String, dynamic>? trace;

  ThreeDSecureBrowserAuthenticate({
    this.browser,
    this.card,
    this.challenge,
    this.customer,
    this.purchase,
    this.serverTransactionID,
    this.shipping,
    this.status,
    this.threeDSecureChallengeIndicator,
    this.threeDSecureId,
    this.trace,
  });

  factory ThreeDSecureBrowserAuthenticate.fromMap(Map<String, dynamic> m) => ThreeDSecureBrowserAuthenticate(
        browser: m['browser'] is Map<String, dynamic> ? m['browser'] : null,
        card: m['card'] is Map<String, dynamic> ? m['card'] : null,
        challenge: m['challenge'] is Map<String, dynamic> ? m['challenge'] : null,
        customer: m['customer'],
        purchase: m['purchase'] is Map<String, dynamic> ? m['purchase'] : null,
        serverTransactionID: m['serverTransactionID'] is String ? m['serverTransactionID'] : null,
        shipping: m['shipping'] is Map<String, dynamic> ? m['shipping'] : null,
        status: m['status'] is String ? m['status'] : null,
        threeDSecureChallengeIndicator: m['threeDSecureChallengeIndicator'] is String ? m['threeDSecureChallengeIndicator'] : null,
        threeDSecureId: m['threeDSecureId'] is String ? m['threeDSecureId'] : null,
        trace: m['trace'] is Map<String, dynamic> ? m['trace'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != browser) {
      m['browser'] = browser;
    }
    if (null != card) {
      m['card'] = card;
    }
    if (null != challenge) {
      m['challenge'] = challenge;
    }
    if (null != customer) {
      m['customer'] = customer;
    }
    if (null != purchase) {
      m['purchase'] = purchase;
    }
    if (null != serverTransactionID) {
      m['serverTransactionID'] = serverTransactionID;
    }
    if (null != shipping) {
      m['shipping'] = shipping;
    }
    if (null != status) {
      m['status'] = status;
    }
    if (null != threeDSecureChallengeIndicator) {
      m['threeDSecureChallengeIndicator'] = threeDSecureChallengeIndicator;
    }
    if (null != threeDSecureId) {
      m['threeDSecureId'] = threeDSecureId;
    }
    if (null != trace) {
      m['trace'] = trace;
    }
    return m;
  }
}

class ThreeDSecureBrowserAuthenticateCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? resource_id;
  /// OBJECT
  Map<String, dynamic>? browser;
  /// OBJECT
  Map<String, dynamic>? card;
  /// ONE,OBJECT,NULL
  dynamic customer;
  /// OBJECT
  Map<String, dynamic>? purchase;
  /// OBJECT
  Map<String, dynamic>? shipping;
  /// STRING
  String? threeDSecureChallengeIndicator;
  /// OBJECT
  Map<String, dynamic>? trace;

  ThreeDSecureBrowserAuthenticateCreateData({
    this.account_id,
    this.resource_id,
    this.browser,
    this.card,
    this.customer,
    this.purchase,
    this.shipping,
    this.threeDSecureChallengeIndicator,
    this.trace,
  });

  factory ThreeDSecureBrowserAuthenticateCreateData.fromMap(Map<String, dynamic> m) => ThreeDSecureBrowserAuthenticateCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        resource_id: m['resource_id'] is String ? m['resource_id'] : null,
        browser: m['browser'] is Map<String, dynamic> ? m['browser'] : null,
        card: m['card'] is Map<String, dynamic> ? m['card'] : null,
        customer: m['customer'],
        purchase: m['purchase'] is Map<String, dynamic> ? m['purchase'] : null,
        shipping: m['shipping'] is Map<String, dynamic> ? m['shipping'] : null,
        threeDSecureChallengeIndicator: m['threeDSecureChallengeIndicator'] is String ? m['threeDSecureChallengeIndicator'] : null,
        trace: m['trace'] is Map<String, dynamic> ? m['trace'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != resource_id) {
      m['resource_id'] = resource_id;
    }
    if (null != browser) {
      m['browser'] = browser;
    }
    if (null != card) {
      m['card'] = card;
    }
    if (null != customer) {
      m['customer'] = customer;
    }
    if (null != purchase) {
      m['purchase'] = purchase;
    }
    if (null != shipping) {
      m['shipping'] = shipping;
    }
    if (null != threeDSecureChallengeIndicator) {
      m['threeDSecureChallengeIndicator'] = threeDSecureChallengeIndicator;
    }
    if (null != trace) {
      m['trace'] = trace;
    }
    return m;
  }
}

class ThreeDSecureBrowserInit {
  /// ONE,STRING,NULL
  dynamic acsResultUrl;
  /// ONE,STRING,NULL
  dynamic acsUrl;
  /// STRING
  String? cvv;
  /// STRING (required at the API)
  String? expiry;
  /// STRING (required at the API)
  String? pan;
  /// STRING
  String? paymentDetailsReference;
  /// STRING
  String? serverTransactionID;
  /// STRING
  String? status;
  /// STRING
  String? threeDSecureData;
  /// STRING
  String? threeDSecureId;

  ThreeDSecureBrowserInit({
    this.acsResultUrl,
    this.acsUrl,
    this.cvv,
    this.expiry,
    this.pan,
    this.paymentDetailsReference,
    this.serverTransactionID,
    this.status,
    this.threeDSecureData,
    this.threeDSecureId,
  });

  factory ThreeDSecureBrowserInit.fromMap(Map<String, dynamic> m) => ThreeDSecureBrowserInit(
        acsResultUrl: m['acsResultUrl'],
        acsUrl: m['acsUrl'],
        cvv: m['cvv'] is String ? m['cvv'] : null,
        expiry: m['expiry'] is String ? m['expiry'] : null,
        pan: m['pan'] is String ? m['pan'] : null,
        paymentDetailsReference: m['paymentDetailsReference'] is String ? m['paymentDetailsReference'] : null,
        serverTransactionID: m['serverTransactionID'] is String ? m['serverTransactionID'] : null,
        status: m['status'] is String ? m['status'] : null,
        threeDSecureData: m['threeDSecureData'] is String ? m['threeDSecureData'] : null,
        threeDSecureId: m['threeDSecureId'] is String ? m['threeDSecureId'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != acsResultUrl) {
      m['acsResultUrl'] = acsResultUrl;
    }
    if (null != acsUrl) {
      m['acsUrl'] = acsUrl;
    }
    if (null != cvv) {
      m['cvv'] = cvv;
    }
    if (null != expiry) {
      m['expiry'] = expiry;
    }
    if (null != pan) {
      m['pan'] = pan;
    }
    if (null != paymentDetailsReference) {
      m['paymentDetailsReference'] = paymentDetailsReference;
    }
    if (null != serverTransactionID) {
      m['serverTransactionID'] = serverTransactionID;
    }
    if (null != status) {
      m['status'] = status;
    }
    if (null != threeDSecureData) {
      m['threeDSecureData'] = threeDSecureData;
    }
    if (null != threeDSecureId) {
      m['threeDSecureId'] = threeDSecureId;
    }
    return m;
  }
}

class ThreeDSecureBrowserInitCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING
  String? cvv;
  /// STRING (required at the API)
  String? expiry;
  /// STRING (required at the API)
  String? pan;

  ThreeDSecureBrowserInitCreateData({
    this.account_id,
    this.cvv,
    this.expiry,
    this.pan,
  });

  factory ThreeDSecureBrowserInitCreateData.fromMap(Map<String, dynamic> m) => ThreeDSecureBrowserInitCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        cvv: m['cvv'] is String ? m['cvv'] : null,
        expiry: m['expiry'] is String ? m['expiry'] : null,
        pan: m['pan'] is String ? m['pan'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != cvv) {
      m['cvv'] = cvv;
    }
    if (null != expiry) {
      m['expiry'] = expiry;
    }
    if (null != pan) {
      m['pan'] = pan;
    }
    return m;
  }
}

class TransactionDetail {
  /// OBJECT
  Map<String, dynamic>? amounts;
  /// OBJECT
  Map<String, dynamic>? auth;
  /// OBJECT
  Map<String, dynamic>? card;
  /// OBJECT
  Map<String, dynamic>? customer;
  /// STRING
  String? description;
  /// STRING
  String? id;
  /// ARRAY
  List<dynamic>? items;
  /// OBJECT
  Map<String, dynamic>? level2;
  /// OBJECT
  Map<String, dynamic>? level3;
  /// OBJECT
  Map<String, dynamic>? overrides;
  /// OBJECT
  Map<String, dynamic>? shippingAddress;
  /// STRING (required at the API)
  String? status;
  /// STRING
  String? timestamp;
  /// OBJECT
  Map<String, dynamic>? trace;

  TransactionDetail({
    this.amounts,
    this.auth,
    this.card,
    this.customer,
    this.description,
    this.id,
    this.items,
    this.level2,
    this.level3,
    this.overrides,
    this.shippingAddress,
    this.status,
    this.timestamp,
    this.trace,
  });

  factory TransactionDetail.fromMap(Map<String, dynamic> m) => TransactionDetail(
        amounts: m['amounts'] is Map<String, dynamic> ? m['amounts'] : null,
        auth: m['auth'] is Map<String, dynamic> ? m['auth'] : null,
        card: m['card'] is Map<String, dynamic> ? m['card'] : null,
        customer: m['customer'] is Map<String, dynamic> ? m['customer'] : null,
        description: m['description'] is String ? m['description'] : null,
        id: m['id'] is String ? m['id'] : null,
        items: m['items'] is List<dynamic> ? m['items'] : null,
        level2: m['level2'] is Map<String, dynamic> ? m['level2'] : null,
        level3: m['level3'] is Map<String, dynamic> ? m['level3'] : null,
        overrides: m['overrides'] is Map<String, dynamic> ? m['overrides'] : null,
        shippingAddress: m['shippingAddress'] is Map<String, dynamic> ? m['shippingAddress'] : null,
        status: m['status'] is String ? m['status'] : null,
        timestamp: m['timestamp'] is String ? m['timestamp'] : null,
        trace: m['trace'] is Map<String, dynamic> ? m['trace'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != amounts) {
      m['amounts'] = amounts;
    }
    if (null != auth) {
      m['auth'] = auth;
    }
    if (null != card) {
      m['card'] = card;
    }
    if (null != customer) {
      m['customer'] = customer;
    }
    if (null != description) {
      m['description'] = description;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != items) {
      m['items'] = items;
    }
    if (null != level2) {
      m['level2'] = level2;
    }
    if (null != level3) {
      m['level3'] = level3;
    }
    if (null != overrides) {
      m['overrides'] = overrides;
    }
    if (null != shippingAddress) {
      m['shippingAddress'] = shippingAddress;
    }
    if (null != status) {
      m['status'] = status;
    }
    if (null != timestamp) {
      m['timestamp'] = timestamp;
    }
    if (null != trace) {
      m['trace'] = trace;
    }
    return m;
  }
}

class TransactionDetailLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? transaction_id;

  TransactionDetailLoadMatch({
    this.account_id,
    this.transaction_id,
  });

  factory TransactionDetailLoadMatch.fromMap(Map<String, dynamic> m) => TransactionDetailLoadMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        transaction_id: m['transaction_id'] is String ? m['transaction_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != transaction_id) {
      m['transaction_id'] = transaction_id;
    }
    return m;
  }
}

class TransactionDetailUpdateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? transaction_id;
  /// OBJECT
  Map<String, dynamic>? customer;
  /// STRING
  String? description;
  /// ARRAY
  List<dynamic>? items;
  /// OBJECT
  Map<String, dynamic>? level3;
  /// OBJECT
  Map<String, dynamic>? overrides;
  /// OBJECT
  Map<String, dynamic>? shippingAddress;

  TransactionDetailUpdateData({
    this.account_id,
    this.transaction_id,
    this.customer,
    this.description,
    this.items,
    this.level3,
    this.overrides,
    this.shippingAddress,
  });

  factory TransactionDetailUpdateData.fromMap(Map<String, dynamic> m) => TransactionDetailUpdateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        transaction_id: m['transaction_id'] is String ? m['transaction_id'] : null,
        customer: m['customer'] is Map<String, dynamic> ? m['customer'] : null,
        description: m['description'] is String ? m['description'] : null,
        items: m['items'] is List<dynamic> ? m['items'] : null,
        level3: m['level3'] is Map<String, dynamic> ? m['level3'] : null,
        overrides: m['overrides'] is Map<String, dynamic> ? m['overrides'] : null,
        shippingAddress: m['shippingAddress'] is Map<String, dynamic> ? m['shippingAddress'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != transaction_id) {
      m['transaction_id'] = transaction_id;
    }
    if (null != customer) {
      m['customer'] = customer;
    }
    if (null != description) {
      m['description'] = description;
    }
    if (null != items) {
      m['items'] = items;
    }
    if (null != level3) {
      m['level3'] = level3;
    }
    if (null != overrides) {
      m['overrides'] = overrides;
    }
    if (null != shippingAddress) {
      m['shippingAddress'] = shippingAddress;
    }
    return m;
  }
}

class TransactionMeta {
  /// OBJECT
  Map<String, dynamic>? customer;
  /// STRING
  String? description;
  /// ARRAY
  List<dynamic>? items;
  /// OBJECT
  Map<String, dynamic>? level2;
  /// OBJECT
  Map<String, dynamic>? level3;
  /// OBJECT
  Map<String, dynamic>? shippingAddress;
  /// OBJECT
  Map<String, dynamic>? trace;

  TransactionMeta({
    this.customer,
    this.description,
    this.items,
    this.level2,
    this.level3,
    this.shippingAddress,
    this.trace,
  });

  factory TransactionMeta.fromMap(Map<String, dynamic> m) => TransactionMeta(
        customer: m['customer'] is Map<String, dynamic> ? m['customer'] : null,
        description: m['description'] is String ? m['description'] : null,
        items: m['items'] is List<dynamic> ? m['items'] : null,
        level2: m['level2'] is Map<String, dynamic> ? m['level2'] : null,
        level3: m['level3'] is Map<String, dynamic> ? m['level3'] : null,
        shippingAddress: m['shippingAddress'] is Map<String, dynamic> ? m['shippingAddress'] : null,
        trace: m['trace'] is Map<String, dynamic> ? m['trace'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != customer) {
      m['customer'] = customer;
    }
    if (null != description) {
      m['description'] = description;
    }
    if (null != items) {
      m['items'] = items;
    }
    if (null != level2) {
      m['level2'] = level2;
    }
    if (null != level3) {
      m['level3'] = level3;
    }
    if (null != shippingAddress) {
      m['shippingAddress'] = shippingAddress;
    }
    if (null != trace) {
      m['trace'] = trace;
    }
    return m;
  }
}

class TransactionMetaCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// OBJECT
  Map<String, dynamic>? customer;
  /// STRING
  String? description;
  /// ARRAY
  List<dynamic>? items;
  /// OBJECT
  Map<String, dynamic>? level2;
  /// OBJECT
  Map<String, dynamic>? level3;
  /// OBJECT
  Map<String, dynamic>? shippingAddress;
  /// OBJECT
  Map<String, dynamic>? trace;

  TransactionMetaCreateData({
    this.account_id,
    this.customer,
    this.description,
    this.items,
    this.level2,
    this.level3,
    this.shippingAddress,
    this.trace,
  });

  factory TransactionMetaCreateData.fromMap(Map<String, dynamic> m) => TransactionMetaCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        customer: m['customer'] is Map<String, dynamic> ? m['customer'] : null,
        description: m['description'] is String ? m['description'] : null,
        items: m['items'] is List<dynamic> ? m['items'] : null,
        level2: m['level2'] is Map<String, dynamic> ? m['level2'] : null,
        level3: m['level3'] is Map<String, dynamic> ? m['level3'] : null,
        shippingAddress: m['shippingAddress'] is Map<String, dynamic> ? m['shippingAddress'] : null,
        trace: m['trace'] is Map<String, dynamic> ? m['trace'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != customer) {
      m['customer'] = customer;
    }
    if (null != description) {
      m['description'] = description;
    }
    if (null != items) {
      m['items'] = items;
    }
    if (null != level2) {
      m['level2'] = level2;
    }
    if (null != level3) {
      m['level3'] = level3;
    }
    if (null != shippingAddress) {
      m['shippingAddress'] = shippingAddress;
    }
    if (null != trace) {
      m['trace'] = trace;
    }
    return m;
  }
}

class Webhook {
  /// STRING (required at the API)
  String? event;
  /// STRING
  String? id;
  /// STRING (required at the API)
  String? url;

  Webhook({
    this.event,
    this.id,
    this.url,
  });

  factory Webhook.fromMap(Map<String, dynamic> m) => Webhook(
        event: m['event'] is String ? m['event'] : null,
        id: m['id'] is String ? m['id'] : null,
        url: m['url'] is String ? m['url'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != event) {
      m['event'] = event;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != url) {
      m['url'] = url;
    }
    return m;
  }
}

class WebhookLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;

  WebhookLoadMatch({
    this.account_id,
    this.id,
  });

  factory WebhookLoadMatch.fromMap(Map<String, dynamic> m) => WebhookLoadMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    return m;
  }
}

class WebhookListMatch {
  /// STRING (required at the API)
  String? account_id;

  WebhookListMatch({
    this.account_id,
  });

  factory WebhookListMatch.fromMap(Map<String, dynamic> m) => WebhookListMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    return m;
  }
}

class WebhookCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? event;
  /// STRING (required at the API)
  String? url;

  WebhookCreateData({
    this.account_id,
    this.event,
    this.url,
  });

  factory WebhookCreateData.fromMap(Map<String, dynamic> m) => WebhookCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        event: m['event'] is String ? m['event'] : null,
        url: m['url'] is String ? m['url'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != event) {
      m['event'] = event;
    }
    if (null != url) {
      m['url'] = url;
    }
    return m;
  }
}

class WebhookUpdateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;
  /// STRING
  String? event;
  /// STRING
  String? url;

  WebhookUpdateData({
    this.account_id,
    this.id,
    this.event,
    this.url,
  });

  factory WebhookUpdateData.fromMap(Map<String, dynamic> m) => WebhookUpdateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
        event: m['event'] is String ? m['event'] : null,
        url: m['url'] is String ? m['url'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    if (null != event) {
      m['event'] = event;
    }
    if (null != url) {
      m['url'] = url;
    }
    return m;
  }
}

class WebhookRemoveMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;

  WebhookRemoveMatch({
    this.account_id,
    this.id,
  });

  factory WebhookRemoveMatch.fromMap(Map<String, dynamic> m) => WebhookRemoveMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        id: m['id'] is String ? m['id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != id) {
      m['id'] = id;
    }
    return m;
  }
}

