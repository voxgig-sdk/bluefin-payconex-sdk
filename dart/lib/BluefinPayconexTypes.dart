// Typed models for the BluefinPayconex SDK.
//
// GENERATED from the API model: main.kit.entity.<e>.fields{} and per-op
// params (op.<name>.points[].g.params[]). Field/param types come from the
// canonical type sentinels (source of truth: @voxgig/apidef VALID_CANON).
// Do not edit by hand.
//
// The operation pipeline passes plain maps; these classes are the typed,
// convertible view: `BluefinPayconex.fromMap(ent.data())` / `model.toMap()`.

class AccountUpdater {
  AccountUpdater();

  factory AccountUpdater.fromMap(Map<String, dynamic> m) => AccountUpdater();

  Map<String, dynamic> toMap() => <String, dynamic>{};
}

class AccountUpdaterRemoveMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING
  String? record_id;
  /// STRING (required at the API)
  String? subscription_id;

  AccountUpdaterRemoveMatch({
    this.account_id,
    this.record_id,
    this.subscription_id,
  });

  factory AccountUpdaterRemoveMatch.fromMap(Map<String, dynamic> m) => AccountUpdaterRemoveMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        record_id: m['record_id'] is String ? m['record_id'] : null,
        subscription_id: m['subscription_id'] is String ? m['subscription_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != record_id) {
      m['record_id'] = record_id;
    }
    if (null != subscription_id) {
      m['subscription_id'] = subscription_id;
    }
    return m;
  }
}

class AccountUpdaterSchedule {
  /// BOOLEAN
  bool? enabled;
  /// STRING
  String? periodDate;
  /// STRING (required at the API)
  String? periodId;
  /// STRING
  String? responseFormat;
  /// ARRAY (required at the API)
  List<dynamic>? tokens;

  AccountUpdaterSchedule({
    this.enabled,
    this.periodDate,
    this.periodId,
    this.responseFormat,
    this.tokens,
  });

  factory AccountUpdaterSchedule.fromMap(Map<String, dynamic> m) => AccountUpdaterSchedule(
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        periodDate: m['periodDate'] is String ? m['periodDate'] : null,
        periodId: m['periodId'] is String ? m['periodId'] : null,
        responseFormat: m['responseFormat'] is String ? m['responseFormat'] : null,
        tokens: m['tokens'] is List<dynamic> ? m['tokens'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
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

class AccountUpdaterScheduleCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// BOOLEAN
  bool? enabled;
  /// STRING
  String? periodDate;
  /// STRING (required at the API)
  String? periodId;
  /// STRING
  String? responseFormat;
  /// ARRAY (required at the API)
  List<dynamic>? tokens;

  AccountUpdaterScheduleCreateData({
    this.account_id,
    this.enabled,
    this.periodDate,
    this.periodId,
    this.responseFormat,
    this.tokens,
  });

  factory AccountUpdaterScheduleCreateData.fromMap(Map<String, dynamic> m) => AccountUpdaterScheduleCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        periodDate: m['periodDate'] is String ? m['periodDate'] : null,
        periodId: m['periodId'] is String ? m['periodId'] : null,
        responseFormat: m['responseFormat'] is String ? m['responseFormat'] : null,
        tokens: m['tokens'] is List<dynamic> ? m['tokens'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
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
  /// ARRAY (required at the API)
  List<dynamic>? cards;
  /// STRING (required at the API)
  String? createdAt;
  /// BOOLEAN
  bool? enabled;
  /// STRING
  String? expiry;
  /// STRING (required at the API)
  String? id;
  /// OBJECT
  Map<String, dynamic>? mostRecentUpdate;
  /// STRING
  String? periodDate;
  /// STRING (required at the API)
  String? periodId;
  /// STRING
  String? responseFormat;
  /// STRING (required at the API)
  String? token;
  /// ARRAY (required at the API)
  List<dynamic>? tokens;
  /// STRING (required at the API)
  String? type;
  /// STRING (required at the API)
  String? updatedAt;

  AccountUpdaterScheduleWithResult({
    this.cards,
    this.createdAt,
    this.enabled,
    this.expiry,
    this.id,
    this.mostRecentUpdate,
    this.periodDate,
    this.periodId,
    this.responseFormat,
    this.token,
    this.tokens,
    this.type,
    this.updatedAt,
  });

  factory AccountUpdaterScheduleWithResult.fromMap(Map<String, dynamic> m) => AccountUpdaterScheduleWithResult(
        cards: m['cards'] is List<dynamic> ? m['cards'] : null,
        createdAt: m['createdAt'] is String ? m['createdAt'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        expiry: m['expiry'] is String ? m['expiry'] : null,
        id: m['id'] is String ? m['id'] : null,
        mostRecentUpdate: m['mostRecentUpdate'] is Map<String, dynamic> ? m['mostRecentUpdate'] : null,
        periodDate: m['periodDate'] is String ? m['periodDate'] : null,
        periodId: m['periodId'] is String ? m['periodId'] : null,
        responseFormat: m['responseFormat'] is String ? m['responseFormat'] : null,
        token: m['token'] is String ? m['token'] : null,
        tokens: m['tokens'] is List<dynamic> ? m['tokens'] : null,
        type: m['type'] is String ? m['type'] : null,
        updatedAt: m['updatedAt'] is String ? m['updatedAt'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != cards) {
      m['cards'] = cards;
    }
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
    if (null != periodDate) {
      m['periodDate'] = periodDate;
    }
    if (null != periodId) {
      m['periodId'] = periodId;
    }
    if (null != responseFormat) {
      m['responseFormat'] = responseFormat;
    }
    if (null != token) {
      m['token'] = token;
    }
    if (null != tokens) {
      m['tokens'] = tokens;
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

class AccountUpdaterScheduleWithResultCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// ARRAY (required at the API)
  List<dynamic>? cards;
  /// STRING (required at the API)
  String? createdAt;
  /// BOOLEAN
  bool? enabled;
  /// STRING
  String? expiry;
  /// STRING (required at the API)
  String? id;
  /// OBJECT
  Map<String, dynamic>? mostRecentUpdate;
  /// STRING
  String? periodDate;
  /// STRING (required at the API)
  String? periodId;
  /// STRING
  String? responseFormat;
  /// STRING (required at the API)
  String? token;
  /// ARRAY (required at the API)
  List<dynamic>? tokens;
  /// STRING (required at the API)
  String? type;
  /// STRING (required at the API)
  String? updatedAt;

  AccountUpdaterScheduleWithResultCreateData({
    this.account_id,
    this.cards,
    this.createdAt,
    this.enabled,
    this.expiry,
    this.id,
    this.mostRecentUpdate,
    this.periodDate,
    this.periodId,
    this.responseFormat,
    this.token,
    this.tokens,
    this.type,
    this.updatedAt,
  });

  factory AccountUpdaterScheduleWithResultCreateData.fromMap(Map<String, dynamic> m) => AccountUpdaterScheduleWithResultCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        cards: m['cards'] is List<dynamic> ? m['cards'] : null,
        createdAt: m['createdAt'] is String ? m['createdAt'] : null,
        enabled: m['enabled'] is bool ? m['enabled'] : null,
        expiry: m['expiry'] is String ? m['expiry'] : null,
        id: m['id'] is String ? m['id'] : null,
        mostRecentUpdate: m['mostRecentUpdate'] is Map<String, dynamic> ? m['mostRecentUpdate'] : null,
        periodDate: m['periodDate'] is String ? m['periodDate'] : null,
        periodId: m['periodId'] is String ? m['periodId'] : null,
        responseFormat: m['responseFormat'] is String ? m['responseFormat'] : null,
        token: m['token'] is String ? m['token'] : null,
        tokens: m['tokens'] is List<dynamic> ? m['tokens'] : null,
        type: m['type'] is String ? m['type'] : null,
        updatedAt: m['updatedAt'] is String ? m['updatedAt'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != cards) {
      m['cards'] = cards;
    }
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
    if (null != periodDate) {
      m['periodDate'] = periodDate;
    }
    if (null != periodId) {
      m['periodId'] = periodId;
    }
    if (null != responseFormat) {
      m['responseFormat'] = responseFormat;
    }
    if (null != token) {
      m['token'] = token;
    }
    if (null != tokens) {
      m['tokens'] = tokens;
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

class AccountUpdaterSubscriptionWithResult {
  /// ARRAY
  List<dynamic>? account_updater_pan_updates;
  /// ARRAY
  List<dynamic>? account_updater_shieldconex_updates;
  /// ARRAY
  List<dynamic>? account_updater_token_updates;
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
    this.account_updater_shieldconex_updates,
    this.account_updater_token_updates,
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
        account_updater_shieldconex_updates: m['account_updater_shieldconex_updates'] is List<dynamic> ? m['account_updater_shieldconex_updates'] : null,
        account_updater_token_updates: m['account_updater_token_updates'] is List<dynamic> ? m['account_updater_token_updates'] : null,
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
    if (null != account_updater_shieldconex_updates) {
      m['account_updater_shieldconex_updates'] = account_updater_shieldconex_updates;
    }
    if (null != account_updater_token_updates) {
      m['account_updater_token_updates'] = account_updater_token_updates;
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

class AccountUpdaterSubscriptionWithResultLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? subscription_id;

  AccountUpdaterSubscriptionWithResultLoadMatch({
    this.account_id,
    this.subscription_id,
  });

  factory AccountUpdaterSubscriptionWithResultLoadMatch.fromMap(Map<String, dynamic> m) => AccountUpdaterSubscriptionWithResultLoadMatch(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        subscription_id: m['subscription_id'] is String ? m['subscription_id'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != subscription_id) {
      m['subscription_id'] = subscription_id;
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
  /// ARRAY
  List<dynamic>? account_updater_shieldconex_updates;
  /// ARRAY
  List<dynamic>? account_updater_token_updates;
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

  AccountUpdaterSubscriptionWithResultCreateData({
    this.account_id,
    this.subscription_id,
    this.account_updater_pan_updates,
    this.account_updater_shieldconex_updates,
    this.account_updater_token_updates,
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

  factory AccountUpdaterSubscriptionWithResultCreateData.fromMap(Map<String, dynamic> m) => AccountUpdaterSubscriptionWithResultCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        subscription_id: m['subscription_id'] is String ? m['subscription_id'] : null,
        account_updater_pan_updates: m['account_updater_pan_updates'] is List<dynamic> ? m['account_updater_pan_updates'] : null,
        account_updater_shieldconex_updates: m['account_updater_shieldconex_updates'] is List<dynamic> ? m['account_updater_shieldconex_updates'] : null,
        account_updater_token_updates: m['account_updater_token_updates'] is List<dynamic> ? m['account_updater_token_updates'] : null,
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
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != subscription_id) {
      m['subscription_id'] = subscription_id;
    }
    if (null != account_updater_pan_updates) {
      m['account_updater_pan_updates'] = account_updater_pan_updates;
    }
    if (null != account_updater_shieldconex_updates) {
      m['account_updater_shieldconex_updates'] = account_updater_shieldconex_updates;
    }
    if (null != account_updater_token_updates) {
      m['account_updater_token_updates'] = account_updater_token_updates;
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

class AccountUpdaterSubscriptionWithResultUpdateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? subscription_id;
  /// ARRAY
  List<dynamic>? account_updater_pan_updates;
  /// ARRAY
  List<dynamic>? account_updater_shieldconex_updates;
  /// ARRAY
  List<dynamic>? account_updater_token_updates;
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

  AccountUpdaterSubscriptionWithResultUpdateData({
    this.account_id,
    this.subscription_id,
    this.account_updater_pan_updates,
    this.account_updater_shieldconex_updates,
    this.account_updater_token_updates,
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

  factory AccountUpdaterSubscriptionWithResultUpdateData.fromMap(Map<String, dynamic> m) => AccountUpdaterSubscriptionWithResultUpdateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        subscription_id: m['subscription_id'] is String ? m['subscription_id'] : null,
        account_updater_pan_updates: m['account_updater_pan_updates'] is List<dynamic> ? m['account_updater_pan_updates'] : null,
        account_updater_shieldconex_updates: m['account_updater_shieldconex_updates'] is List<dynamic> ? m['account_updater_shieldconex_updates'] : null,
        account_updater_token_updates: m['account_updater_token_updates'] is List<dynamic> ? m['account_updater_token_updates'] : null,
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
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != subscription_id) {
      m['subscription_id'] = subscription_id;
    }
    if (null != account_updater_pan_updates) {
      m['account_updater_pan_updates'] = account_updater_pan_updates;
    }
    if (null != account_updater_shieldconex_updates) {
      m['account_updater_shieldconex_updates'] = account_updater_shieldconex_updates;
    }
    if (null != account_updater_token_updates) {
      m['account_updater_token_updates'] = account_updater_token_updates;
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

class AccountUpdaterUpdateLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;

  AccountUpdaterUpdateLoadMatch({
    this.account_id,
    this.id,
  });

  factory AccountUpdaterUpdateLoadMatch.fromMap(Map<String, dynamic> m) => AccountUpdaterUpdateLoadMatch(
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

  ApiKeyCreateData({
    this.account_id,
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

  factory ApiKeyCreateData.fromMap(Map<String, dynamic> m) => ApiKeyCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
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
  /// STRING
  String? secret;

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
    this.secret,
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
        secret: m['secret'] is String ? m['secret'] : null,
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
    if (null != secret) {
      m['secret'] = secret;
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

class ApplePayMerchantDetailListMatch {
  /// INTEGER (required at the API)
  int? account_id;

  ApplePayMerchantDetailListMatch({
    this.account_id,
  });

  factory ApplePayMerchantDetailListMatch.fromMap(Map<String, dynamic> m) => ApplePayMerchantDetailListMatch(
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
  /// STRING (required at the API)
  String? merchantUrl;
  /// STRING
  String? partnerMerchantName;
  /// STRING (required at the API)
  String? payconexAccountId;

  ApplePayMerchantDetailCreateData({
    this.account_id,
    this.domains,
    this.merchantUrl,
    this.partnerMerchantName,
    this.payconexAccountId,
  });

  factory ApplePayMerchantDetailCreateData.fromMap(Map<String, dynamic> m) => ApplePayMerchantDetailCreateData(
        account_id: m['account_id'] is int ? m['account_id'] : null,
        domains: m['domains'] is List<dynamic> ? m['domains'] : null,
        merchantUrl: m['merchantUrl'] is String ? m['merchantUrl'] : null,
        partnerMerchantName: m['partnerMerchantName'] is String ? m['partnerMerchantName'] : null,
        payconexAccountId: m['payconexAccountId'] is String ? m['payconexAccountId'] : null,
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
    if (null != partnerMerchantName) {
      m['partnerMerchantName'] = partnerMerchantName;
    }
    if (null != payconexAccountId) {
      m['payconexAccountId'] = payconexAccountId;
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

  ApplePaySessionCreateData({
    this.account_id,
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

  factory ApplePaySessionCreateData.fromMap(Map<String, dynamic> m) => ApplePaySessionCreateData(
        account_id: m['account_id'] is int ? m['account_id'] : null,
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
    if (null != account_id) {
      m['account_id'] = account_id;
    }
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

  DynamicDescriptorCreateData({
    this.account_id,
    this.city,
    this.descriptor,
    this.id,
    this.name,
    this.state,
  });

  factory DynamicDescriptorCreateData.fromMap(Map<String, dynamic> m) => DynamicDescriptorCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        city: m['city'] is String ? m['city'] : null,
        descriptor: m['descriptor'] is String ? m['descriptor'] : null,
        id: m['id'] is String ? m['id'] : null,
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

class IFrameCreateInstance {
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

  IFrameCreateInstance({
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

  factory IFrameCreateInstance.fromMap(Map<String, dynamic> m) => IFrameCreateInstance(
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

class IFrameCreateInstanceCreateData {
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

  IFrameCreateInstanceCreateData({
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

  factory IFrameCreateInstanceCreateData.fromMap(Map<String, dynamic> m) => IFrameCreateInstanceCreateData(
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

class IFrameInstance {
  /// STRING
  String? id;

  IFrameInstance({
    this.id,
  });

  factory IFrameInstance.fromMap(Map<String, dynamic> m) => IFrameInstance(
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

class IFrameInstanceLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;
  /// STRING (required at the API)
  String? payment_iframe_id;

  IFrameInstanceLoadMatch({
    this.account_id,
    this.id,
    this.payment_iframe_id,
  });

  factory IFrameInstanceLoadMatch.fromMap(Map<String, dynamic> m) => IFrameInstanceLoadMatch(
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
  /// STRING
  String? id;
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
    this.id,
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
        id: m['id'] is String ? m['id'] : null,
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
  String? id;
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
    this.id,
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
        id: m['id'] is String ? m['id'] : null,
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

class Init {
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
  /// OBJECT (required at the API)
  Map<String, dynamic>? shippingAddress;
  /// OBJECT
  Map<String, dynamic>? trace;

  Init({
    this.customer,
    this.description,
    this.items,
    this.level2,
    this.level3,
    this.shippingAddress,
    this.trace,
  });

  factory Init.fromMap(Map<String, dynamic> m) => Init(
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

class InitCreateData {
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
  /// OBJECT (required at the API)
  Map<String, dynamic>? shippingAddress;
  /// OBJECT
  Map<String, dynamic>? trace;

  InitCreateData({
    this.account_id,
    this.customer,
    this.description,
    this.items,
    this.level2,
    this.level3,
    this.shippingAddress,
    this.trace,
  });

  factory InitCreateData.fromMap(Map<String, dynamic> m) => InitCreateData(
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

class ListApiKeyScopesEntry {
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

  ListApiKeyScopesEntry({
    this.category,
    this.description,
    this.enabled,
    this.level,
    this.scope,
  });

  factory ListApiKeyScopesEntry.fromMap(Map<String, dynamic> m) => ListApiKeyScopesEntry(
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

class ListApiKeyScopesEntryListMatch {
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

  ListApiKeyScopesEntryListMatch({
    this.category,
    this.description,
    this.enabled,
    this.level,
    this.scope,
  });

  factory ListApiKeyScopesEntryListMatch.fromMap(Map<String, dynamic> m) => ListApiKeyScopesEntryListMatch(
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

class PaymentIframe {
  /// STRING
  String? id;

  PaymentIframe({
    this.id,
  });

  factory PaymentIframe.fromMap(Map<String, dynamic> m) => PaymentIframe(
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

class PaymentIframeRemoveMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? id;

  PaymentIframeRemoveMatch({
    this.account_id,
    this.id,
  });

  factory PaymentIframeRemoveMatch.fromMap(Map<String, dynamic> m) => PaymentIframeRemoveMatch(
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

class ThreeDSecureAuth {
  /// OBJECT (required at the API)
  Map<String, dynamic>? browser;
  /// OBJECT (required at the API)
  Map<String, dynamic>? card;
  /// OBJECT
  Map<String, dynamic>? challenge;
  /// OBJECT
  Map<String, dynamic>? customer;
  /// OBJECT (required at the API)
  Map<String, dynamic>? purchase;
  /// STRING
  String? serverTransactionID;
  /// OBJECT (required at the API)
  Map<String, dynamic>? shipping;
  /// STRING
  String? status;
  /// STRING
  String? threeDSecureChallengeIndicator;
  /// STRING
  String? threeDSecureId;
  /// OBJECT
  Map<String, dynamic>? trace;

  ThreeDSecureAuth({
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

  factory ThreeDSecureAuth.fromMap(Map<String, dynamic> m) => ThreeDSecureAuth(
        browser: m['browser'] is Map<String, dynamic> ? m['browser'] : null,
        card: m['card'] is Map<String, dynamic> ? m['card'] : null,
        challenge: m['challenge'] is Map<String, dynamic> ? m['challenge'] : null,
        customer: m['customer'] is Map<String, dynamic> ? m['customer'] : null,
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

class ThreeDSecureAuthCreateData {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? resource_id;
  /// OBJECT (required at the API)
  Map<String, dynamic>? browser;
  /// OBJECT (required at the API)
  Map<String, dynamic>? card;
  /// OBJECT
  Map<String, dynamic>? challenge;
  /// OBJECT
  Map<String, dynamic>? customer;
  /// OBJECT (required at the API)
  Map<String, dynamic>? purchase;
  /// STRING
  String? serverTransactionID;
  /// OBJECT (required at the API)
  Map<String, dynamic>? shipping;
  /// STRING
  String? status;
  /// STRING
  String? threeDSecureChallengeIndicator;
  /// STRING
  String? threeDSecureId;
  /// OBJECT
  Map<String, dynamic>? trace;

  ThreeDSecureAuthCreateData({
    this.account_id,
    this.resource_id,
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

  factory ThreeDSecureAuthCreateData.fromMap(Map<String, dynamic> m) => ThreeDSecureAuthCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        resource_id: m['resource_id'] is String ? m['resource_id'] : null,
        browser: m['browser'] is Map<String, dynamic> ? m['browser'] : null,
        card: m['card'] is Map<String, dynamic> ? m['card'] : null,
        challenge: m['challenge'] is Map<String, dynamic> ? m['challenge'] : null,
        customer: m['customer'] is Map<String, dynamic> ? m['customer'] : null,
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

class ThreeDSecureBrowserInit {
  /// STRING
  String? acsResultUrl;
  /// STRING
  String? acsUrl;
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
        acsResultUrl: m['acsResultUrl'] is String ? m['acsResultUrl'] : null,
        acsUrl: m['acsUrl'] is String ? m['acsUrl'] : null,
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
  String? acsResultUrl;
  /// STRING
  String? acsUrl;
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

  ThreeDSecureBrowserInitCreateData({
    this.account_id,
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

  factory ThreeDSecureBrowserInitCreateData.fromMap(Map<String, dynamic> m) => ThreeDSecureBrowserInitCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        acsResultUrl: m['acsResultUrl'] is String ? m['acsResultUrl'] : null,
        acsUrl: m['acsUrl'] is String ? m['acsUrl'] : null,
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
    if (null != account_id) {
      m['account_id'] = account_id;
    }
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

class ThreeDSecureStatus {
  /// OBJECT
  Map<String, dynamic>? error;
  /// OBJECT
  Map<String, dynamic>? info;
  /// STRING
  String? serverTransactionID;
  /// STRING
  String? status;
  /// OBJECT
  Map<String, dynamic>? threeDSecure;
  /// STRING
  String? threeDSecureId;

  ThreeDSecureStatus({
    this.error,
    this.info,
    this.serverTransactionID,
    this.status,
    this.threeDSecure,
    this.threeDSecureId,
  });

  factory ThreeDSecureStatus.fromMap(Map<String, dynamic> m) => ThreeDSecureStatus(
        error: m['error'] is Map<String, dynamic> ? m['error'] : null,
        info: m['info'] is Map<String, dynamic> ? m['info'] : null,
        serverTransactionID: m['serverTransactionID'] is String ? m['serverTransactionID'] : null,
        status: m['status'] is String ? m['status'] : null,
        threeDSecure: m['threeDSecure'] is Map<String, dynamic> ? m['threeDSecure'] : null,
        threeDSecureId: m['threeDSecureId'] is String ? m['threeDSecureId'] : null,
      );

  Map<String, dynamic> toMap() {
    final m = <String, dynamic>{};
    if (null != error) {
      m['error'] = error;
    }
    if (null != info) {
      m['info'] = info;
    }
    if (null != serverTransactionID) {
      m['serverTransactionID'] = serverTransactionID;
    }
    if (null != status) {
      m['status'] = status;
    }
    if (null != threeDSecure) {
      m['threeDSecure'] = threeDSecure;
    }
    if (null != threeDSecureId) {
      m['threeDSecureId'] = threeDSecureId;
    }
    return m;
  }
}

class ThreeDSecureStatusLoadMatch {
  /// STRING (required at the API)
  String? account_id;
  /// STRING (required at the API)
  String? resource_id;

  ThreeDSecureStatusLoadMatch({
    this.account_id,
    this.resource_id,
  });

  factory ThreeDSecureStatusLoadMatch.fromMap(Map<String, dynamic> m) => ThreeDSecureStatusLoadMatch(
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

class TransactionDetail {
  /// OBJECT (required at the API)
  Map<String, dynamic>? amounts;
  /// OBJECT (required at the API)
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
  /// OBJECT (required at the API)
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
  /// STRING
  String? status;
  /// STRING
  String? timestamp;
  /// OBJECT
  Map<String, dynamic>? trace;

  TransactionDetailUpdateData({
    this.account_id,
    this.transaction_id,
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

  factory TransactionDetailUpdateData.fromMap(Map<String, dynamic> m) => TransactionDetailUpdateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        transaction_id: m['transaction_id'] is String ? m['transaction_id'] : null,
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
    if (null != account_id) {
      m['account_id'] = account_id;
    }
    if (null != transaction_id) {
      m['transaction_id'] = transaction_id;
    }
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
  /// STRING
  String? id;
  /// STRING (required at the API)
  String? url;

  WebhookCreateData({
    this.account_id,
    this.event,
    this.id,
    this.url,
  });

  factory WebhookCreateData.fromMap(Map<String, dynamic> m) => WebhookCreateData(
        account_id: m['account_id'] is String ? m['account_id'] : null,
        event: m['event'] is String ? m['event'] : null,
        id: m['id'] is String ? m['id'] : null,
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
    if (null != id) {
      m['id'] = id;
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

