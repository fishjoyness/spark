class AccountProfile {
  final String phone;
  final String nickname;
  final String signature;
  final String gender;
  final String birthday;

  const AccountProfile({
    required this.phone,
    required this.nickname,
    this.signature = '',
    this.gender = '未设置',
    this.birthday = '未设置',
  });

  factory AccountProfile.fromMap(Map<Object?, Object?> map) => AccountProfile(
    phone: map['phone'] as String? ?? '',
    nickname: map['nickname'] as String? ?? '',
    signature: map['signature'] as String? ?? '',
    gender: map['gender'] as String? ?? '未设置',
    birthday: map['birthday'] as String? ?? '未设置',
  );

  Map<String, Object?> toMap() => {
    'phone': phone,
    'nickname': nickname,
    'signature': signature,
    'gender': gender,
    'birthday': birthday,
  };
}
