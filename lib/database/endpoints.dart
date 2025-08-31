import 'package:flutter_dotenv/flutter_dotenv.dart';

class DatabaseApi {
  static final baseUrl = dotenv.env["SERVER_URL"] ?? "";
  static final chat = "$baseUrl/chat";

  static final updateAskAmount = '$baseUrl/users/updateAskAmount';

  //users
  static final users = "$chat/users";
  static final searchUsers = "$users/search";
  static final getSecurityQuestion = "$users/securityQuestion";
  static final getForgotPasswordMail = "$users/forgetPassword";
  static final getForgotPasswordOtp = "$users/forgetPassword_reset";
  static final addUserContact = "$users/addContact";
  static final removeUserContact = "$users/removeContact";
  static final getallContact = "$users/contactList";
  static final changePassword = "$users/changePasssword";
  static final getUserInfo = "$users/user";
  static final getOtherUserInfo = "$users/otherUser";
  static final updateFCMToken = "$users/updateFCMToken";
  static final updateLastSeen = "$users/updateLastSeen";

  //transactions
  static final tx = "$baseUrl/tx";
  static final getRefferedUser = "$tx/refferedUserlist";
  static final buyCrypto = "$tx/buy";
  static final sendCrypto = "$tx/send";
  static final sendBonus = "$tx/sendbonus";
  static final getSenderQR = "$tx/senderQRCode";
  static final withdraw = "$tx/withdraw";
  static final checkAddress = "$tx/checkAddress";
  static final topUp = "$tx/topup";

  //contacts
  static final addContact = "$chat/contacts/add";
  static final removeContact = "$chat/contacts/remove";
  static final getContactList = "$chat/contacts/contactlist";

  // chat
  static final groupChat = "$chat/group";
  static final groupChatMessages = "$groupChat/getGroupMessages";
  static final deleteGroup = "$groupChat/deleteGroup";
  static final getAllChats = "$groupChat/allChats";
  static final createGroup = "$groupChat/createGroup";
  static final groupInfo = "$groupChat/groupInfo";
  static final editGroupInfo = "$groupChat/groupInfo_edit";
  static final addToGroup = "$groupChat/addToGroup";
  static final removeFromGroup = "$groupChat/removeFromGroup";
  static final exitFromGroup = "$groupChat/exitFromGroup";
  static final updateGroupImage = "$groupChat/updateGroupImage";
  static final updateGroupname = "$groupChat/updateGroupName";
  static final removedUserList = "$groupChat/get_removed_userlist";
  static final getOnetoOneMessageBulk = "$chat/chats/getOneToOneMessageBulk";
  static final sendMessage = "$chat/chats/add";
  static final getPaymentLink = "$chat/chats/paychat/create-payment-link";
  static final addContactPaychat = "$chat/chats/paychat/addContact";

  //calls
  static final calls = "$chat/calls";
  static final callHistory = "$calls/history?count=100&page=1&chatType=both";
  static final callInitiate = "$calls/initiate";
  static final callAccept = "$calls/accept";
  static final callEnd = "$calls/end";

  //settings
  static final settings = "$baseUrl/settings";
  static final countryCodes = "$settings/countryCodes";
  static final getCurrencies = "$settings/listCurrencies";
  static final getStates = "$settings/listStates";
  static final getTimeZones = "$settings/listTimeZones";
  static final getProfile = "$settings/myProfile";
  static final updateBusinessDetails = "$settings/businessDetails";
  static final updatePersonalDetails = "$settings/personalDetails";
  static final addBankDetails = "$settings/addBankDetails";
  static final bankDetails = "$settings/bankDetails";
  static final addCreditCard = "$settings/addCreditCard";
  static final updateKyc = "$settings/updatekyc";
  static final checkExpiry = "$settings/checkExpiry";
  static final updateBusinessLogo = "$settings/updateBusinessLogo";
  static final changeNumber = "$settings/changeNumber";
  static final getPreferences = "$settings/preferences";
  static final changePin = "$settings/changePin";
  static final setSecurityQuestion = "$settings/setSecurityQuestion";
  static final updateLanguage = "$settings/updateLanguage";
  static final updateCurrency = "$settings/updateCurrency";
  static final get2faQRCode = "$settings/qrcode";
  static final gAuth = "$settings/gAuth";
  static final gAuthStatus = "$settings/auth2Status";
  static final disableGAuth = "$settings/disableAuth2";
  static final createInvoice = "$settings/createInvoice";
  static final updateLegalName = "$settings/updatelegalname";
  static final addWhiteList = "$settings/addWhitelist";
  static final getWhiteListed = "$settings/getWhitelisted";
  static final removeWhiteListed = "$settings/removeWhitelisted";
  static final setWhiteListed = "$settings/setWhitelisted";
  static final setCoinStatus = "$settings/setCoinStatus";
  static final getCoinStatus = "$settings/getCoinStatus";
  static final setFMCToken = "$settings/setFMCToken";
  static final toogleWhiteList = "$settings/toggleWhitelist";
  static final logout = "$settings/logout";

  //details
  static final detail = "$baseUrl/detail";

  static final getUserDetails = "$detail/user";
  static final receiveInvoicesToEmail = "$detail/getInvoices";
  static final getIndustries = "$detail/getIndustries";
  static final updateprofile = "$detail/profileIndustryUpdate";
  static final getUserStatusOption = "$detail/listStatus";
  static final getMoodList = "$detail/listMood";
  static final getStatusList = "$detail/listStatus";
  static final getBankDetails = "$detail/getBankDetails";
  static final getCountryDetails = "$settings/countryCodes";
  static final getCryptoMarketData = "$detail/marketdata_";

  //moonpay
  static final getMoonpayTransactionStatus = "$baseUrl/moonpay/updateTxStatus";

  //users
  static final login = "$baseUrl/users/login";
}
