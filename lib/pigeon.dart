import 'dart:async';
import 'dart:typed_data' show Float64List, Int32List, Int64List, Uint8List;

import 'package:flutter/foundation.dart' show ReadBuffer, WriteBuffer;
import 'package:flutter/services.dart';

PlatformException _createConnectionError(String channelName) {
  return PlatformException(
    code: 'channel-error',
    message: 'Unable to establish connection on channel: "$channelName".',
  );
}

class UserDetails {
  UserDetails({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.avatar,
    this.role,
    this.status,
    this.createdAt,
    this.lastLogin,
    this.emailVerified,
    this.phoneVerified,
    this.bio,
    this.location,
    this.timezone,
    this.language,
    this.preferences,
    this.privacySettings,
    this.permissions,
    this.loginCount,
    this.twoFactorEnabled,
    this.twoFactorMethod,
  });

  String? id;

  String? name;

  String? email;

  String? phone;

  String? avatar;

  String? role;

  String? status;

  String? createdAt;

  String? lastLogin;

  bool? emailVerified;

  bool? phoneVerified;

  String? bio;

  String? location;

  String? timezone;

  String? language;

  Map<String?, Object?>? preferences;

  Map<String?, Object?>? privacySettings;

  List<String?>? permissions;

  int? loginCount;

  bool? twoFactorEnabled;

  String? twoFactorMethod;

  Object encode() {
    return <Object?>[
      id,
      name,
      email,
      phone,
      avatar,
      role,
      status,
      createdAt,
      lastLogin,
      emailVerified,
      phoneVerified,
      bio,
      location,
      timezone,
      language,
      preferences,
      privacySettings,
      permissions,
      loginCount,
      twoFactorEnabled,
      twoFactorMethod,
    ];
  }

  static UserDetails decode(Object result) {
    result as List<Object?>;
    return UserDetails(
      id: result[0] as String?,
      name: result[1] as String?,
      email: result[2] as String?,
      phone: result[3] as String?,
      avatar: result[4] as String?,
      role: result[5] as String?,
      status: result[6] as String?,
      createdAt: result[7] as String?,
      lastLogin: result[8] as String?,
      emailVerified: result[9] as bool?,
      phoneVerified: result[10] as bool?,
      bio: result[11] as String?,
      location: result[12] as String?,
      timezone: result[13] as String?,
      language: result[14] as String?,
      preferences: (result[15] as Map<Object?, Object?>?)?.cast<String?, Object?>(),
      privacySettings: (result[16] as Map<Object?, Object?>?)?.cast<String?, Object?>(),
      permissions: (result[17] as List<Object?>?)?.cast<String?>(),
      loginCount: result[18] as int?,
      twoFactorEnabled: result[19] as bool?,
      twoFactorMethod: result[20] as String?,
    );
  }
}


class _PigeonCodec extends StandardMessageCodec {
  const _PigeonCodec();
  @override
  void writeValue(WriteBuffer buffer, Object? value) {
    if (value is int) {
      buffer.putUint8(4);
      buffer.putInt64(value);
    }    else if (value is UserDetails) {
      buffer.putUint8(129);
      writeValue(buffer, value.encode());
    } else {
      super.writeValue(buffer, value);
    }
  }

  @override
  Object? readValueOfType(int type, ReadBuffer buffer) {
    switch (type) {
      case 129: 
        return UserDetails.decode(readValue(buffer)!);
      default:
        return super.readValueOfType(type, buffer);
    }
  }
}

class UserApi {
  /// Constructor for [UserApi].  The [binaryMessenger] named argument is
  /// available for dependency injection.  If it is left null, the default
  /// BinaryMessenger will be used which routes to the host platform.
  UserApi({BinaryMessenger? binaryMessenger, String messageChannelSuffix = ''})
      : pigeonVar_binaryMessenger = binaryMessenger,
        pigeonVar_messageChannelSuffix = messageChannelSuffix.isNotEmpty ? '.$messageChannelSuffix' : '';
  final BinaryMessenger? pigeonVar_binaryMessenger;

  static const MessageCodec<Object?> pigeonChannelCodec = _PigeonCodec();

  final String pigeonVar_messageChannelSuffix;

  Future<UserDetails?> registerUser(UserDetails user) async {
    final String pigeonVar_channelName = 'dev.flutter.pigeon.greenhouse_smartech_enterprise.UserApi.registerUser$pigeonVar_messageChannelSuffix';
    final BasicMessageChannel<Object?> pigeonVar_channel = BasicMessageChannel<Object?>(
      pigeonVar_channelName,
      pigeonChannelCodec,
      binaryMessenger: pigeonVar_binaryMessenger,
    );
    final List<Object?>? pigeonVar_replyList =
        await pigeonVar_channel.send(<Object?>[user]) as List<Object?>?;
    if (pigeonVar_replyList == null) {
      throw _createConnectionError(pigeonVar_channelName);
    } else if (pigeonVar_replyList.length > 1) {
      throw PlatformException(
        code: pigeonVar_replyList[0]! as String,
        message: pigeonVar_replyList[1] as String?,
        details: pigeonVar_replyList[2],
      );
    } else {
      return (pigeonVar_replyList[0] as UserDetails?);
    }
  }

  Future<UserDetails?> getUserDetails(String userId) async {
    final String pigeonVar_channelName = 'dev.flutter.pigeon.greenhouse_smartech_enterprise.UserApi.getUserDetails$pigeonVar_messageChannelSuffix';
    final BasicMessageChannel<Object?> pigeonVar_channel = BasicMessageChannel<Object?>(
      pigeonVar_channelName,
      pigeonChannelCodec,
      binaryMessenger: pigeonVar_binaryMessenger,
    );
    final List<Object?>? pigeonVar_replyList =
        await pigeonVar_channel.send(<Object?>[userId]) as List<Object?>?;
    if (pigeonVar_replyList == null) {
      throw _createConnectionError(pigeonVar_channelName);
    } else if (pigeonVar_replyList.length > 1) {
      throw PlatformException(
        code: pigeonVar_replyList[0]! as String,
        message: pigeonVar_replyList[1] as String?,
        details: pigeonVar_replyList[2],
      );
    } else {
      return (pigeonVar_replyList[0] as UserDetails?);
    }
  }

  Future<void> updateUserDetails(UserDetails user) async {
    final String pigeonVar_channelName = 'dev.flutter.pigeon.greenhouse_smartech_enterprise.UserApi.updateUserDetails$pigeonVar_messageChannelSuffix';
    final BasicMessageChannel<Object?> pigeonVar_channel = BasicMessageChannel<Object?>(
      pigeonVar_channelName,
      pigeonChannelCodec,
      binaryMessenger: pigeonVar_binaryMessenger,
    );
    final List<Object?>? pigeonVar_replyList =
        await pigeonVar_channel.send(<Object?>[user]) as List<Object?>?;
    if (pigeonVar_replyList == null) {
      throw _createConnectionError(pigeonVar_channelName);
    } else if (pigeonVar_replyList.length > 1) {
      throw PlatformException(
        code: pigeonVar_replyList[0]! as String,
        message: pigeonVar_replyList[1] as String?,
        details: pigeonVar_replyList[2],
      );
    } else {
      return;
    }
  }

  Future<void> deleteUser(String userId) async {
    final String pigeonVar_channelName = 'dev.flutter.pigeon.greenhouse_smartech_enterprise.UserApi.deleteUser$pigeonVar_messageChannelSuffix';
    final BasicMessageChannel<Object?> pigeonVar_channel = BasicMessageChannel<Object?>(
      pigeonVar_channelName,
      pigeonChannelCodec,
      binaryMessenger: pigeonVar_binaryMessenger,
    );
    final List<Object?>? pigeonVar_replyList =
        await pigeonVar_channel.send(<Object?>[userId]) as List<Object?>?;
    if (pigeonVar_replyList == null) {
      throw _createConnectionError(pigeonVar_channelName);
    } else if (pigeonVar_replyList.length > 1) {
      throw PlatformException(
        code: pigeonVar_replyList[0]! as String,
        message: pigeonVar_replyList[1] as String?,
        details: pigeonVar_replyList[2],
      );
    } else {
      return;
    }
  }
}
