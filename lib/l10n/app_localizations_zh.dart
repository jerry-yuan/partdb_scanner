// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get navSearch => '搜索';

  @override
  String get navIpnGenerator => 'IPN 生成器';

  @override
  String get navCategories => '分类';

  @override
  String get navReview => '审核';

  @override
  String get navConfig => '配置';

  @override
  String lowStockBanner(int count) {
    return '$count 个元件库存不足';
  }

  @override
  String get show => '显示';

  @override
  String get dismiss => '忽略';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get refresh => '刷新';

  @override
  String get search => '搜索';

  @override
  String get scan => '扫描';

  @override
  String get print => '打印';

  @override
  String get connect => '连接';

  @override
  String get more => '更多...';

  @override
  String get reset => '重置';

  @override
  String get assign => '分配';

  @override
  String get selectAll => '全选';

  @override
  String get deselectAll => '取消全选';

  @override
  String get commentOptional => '备注（可选）';

  @override
  String get commentHint => '例如：TME 到货、项目使用...';

  @override
  String get saveChanges => '保存更改';

  @override
  String get confirmAndSave => '确认并保存';

  @override
  String get tryAgain => '重试';

  @override
  String get none => '— 无 —';

  @override
  String get filterAll => '全部';

  @override
  String get location => '位置';

  @override
  String get quantity => '数量';

  @override
  String get configTitle => 'Part-DB 配置';

  @override
  String get configBaseUrlHint => '基础 URL（例如 http://192.168.1.10:8000）';

  @override
  String get configScanToken => '扫描令牌';

  @override
  String get configSaveAndVerify => '保存并验证令牌';

  @override
  String configTokenOk(String user) {
    return '✅ 令牌有效（用户：$user）';
  }

  @override
  String configTokenSavedButFailed(String error) {
    return '⚠️ 令牌已保存，但验证失败：$error';
  }

  @override
  String get configZoomLevel => '缩放级别';

  @override
  String get configPrinters => '打印机';

  @override
  String get configSunmiTitle => 'Sunmi 打印机';

  @override
  String get configSunmiSubtitle => '通过 Sunmi 打印小票/标签';

  @override
  String get configNiimbotTitle => 'Niimbot 打印机';

  @override
  String get configNiimbotSubtitle => '通过 Niimbot 蓝牙打印标签';

  @override
  String configAppVersion(String version) {
    return '应用版本 v$version';
  }

  @override
  String get configLanguage => '语言';

  @override
  String get configAuthMethod => '登录方式';

  @override
  String get configAuthMethodToken => 'API 令牌';

  @override
  String get configAuthMethodOAuth => 'OAuth';

  @override
  String get configOAuthLogin => '通过 OAuth 登录';

  @override
  String get configOAuthLoggingIn => '正在登录...';

  @override
  String configOAuthLoggedInAs(String user) {
    return '✅ 已通过 OAuth 登录（用户：$user）';
  }

  @override
  String configOAuthLoggedInButFailed(String error) {
    return '⚠️ 已通过 OAuth 登录，但验证失败：$error';
  }

  @override
  String get configOAuthLogout => '退出登录';

  @override
  String get configOAuthCancelled => 'OAuth 登录已取消';

  @override
  String configOAuthFailed(String error) {
    return 'OAuth 登录错误：$error';
  }

  @override
  String get configOAuthNeedsUrl => '请先输入基础 URL';

  @override
  String get configOAuthExplanation =>
      '使用您的 Part-DB 账户登录，而无需粘贴 API 令牌。需要启用 OAuth 服务器的 Part-DB 2.15 或更高版本。';

  @override
  String get configOAuthClientIdTitle => '需要 OAuth 客户端 ID';

  @override
  String get configOAuthClientIdExplanation =>
      '此服务器已禁用自动注册。请让您的 Part-DB 管理员在“工具 → OAuth 客户端”中使用下面的重定向 URI 创建 OAuth 客户端，然后粘贴他们提供的客户端 ID。';

  @override
  String get configOAuthRedirectUriLabel => '重定向 URI';

  @override
  String get configOAuthRedirectUriCopied => '重定向 URI 已复制';

  @override
  String get configOAuthClientIdLabel => '客户端 ID';

  @override
  String get configOAuthClientIdContinue => '继续';

  @override
  String get searchTitle => '搜索元件';

  @override
  String get searchHint => '输入 IPN、名称、参数...';

  @override
  String get searching => '🔎 正在搜索...';

  @override
  String searchNoResults(String query) {
    return '未找到“$query”的结果';
  }

  @override
  String searchFound(int count) {
    return '找到：$count';
  }

  @override
  String get searchOnlyLowStock => '仅显示低库存';

  @override
  String get searchSortFilter => '排序 / 筛选';

  @override
  String get searchExportCsv => '导出 CSV';

  @override
  String searchExportError(String error) {
    return '导出错误：$error';
  }

  @override
  String get searchInventory => '库存盘点';

  @override
  String get searchOrScan => '搜索或扫描元件';

  @override
  String get recentlyViewed => '最近查看';

  @override
  String get sortSectionTitle => '排序';

  @override
  String get sortNone => '无';

  @override
  String get sortNameAsc => '名称 A-Z';

  @override
  String get sortNameDesc => '名称 Z-A';

  @override
  String get sortStockAsc => '库存 ↑';

  @override
  String get sortStockDesc => '库存 ↓';

  @override
  String get categoryLabel => '分类';

  @override
  String get resetFilters => '重置筛选';

  @override
  String get noLowStockParts => '没有低库存元件';

  @override
  String savedQty(String name, String qty) {
    return '✅ $name：$qty 个';
  }

  @override
  String errorGeneric(String error) {
    return '❌ 错误：$error';
  }

  @override
  String get addPhoto => '添加照片';

  @override
  String get cameraSource => '相机';

  @override
  String get gallerySource => '相册';

  @override
  String get photoAdded => '照片已添加到 PartDB';

  @override
  String uploadError(String error) {
    return '上传错误：$error';
  }

  @override
  String get dataRefreshed => '数据已刷新';

  @override
  String refreshError(String error) {
    return '刷新错误：$error';
  }

  @override
  String get fetchParamsError => '无法获取参数';

  @override
  String savedLot(String location, String qty) {
    return '已保存：$location = $qty';
  }

  @override
  String get printSunmi => '打印（Sunmi）';

  @override
  String get niimbotLabels => 'Niimbot 标签';

  @override
  String get printed => '已打印';

  @override
  String printError(String error) {
    return '打印错误：$error';
  }

  @override
  String categoryText(String category) {
    return '分类：$category';
  }

  @override
  String manufacturerText(String manufacturer) {
    return '制造商：$manufacturer';
  }

  @override
  String tagsText(String tags) {
    return '标签：$tags';
  }

  @override
  String noteText(String note) {
    return '备注：$note';
  }

  @override
  String get parametersLabel => '参数：';

  @override
  String paramUpdated(String name) {
    return '已更新：$name';
  }

  @override
  String saveError(String error) {
    return '保存错误：$error';
  }

  @override
  String labelsFor(String name) {
    return '标签：$name';
  }

  @override
  String get labelTypeSection => '标签类型';

  @override
  String get labelDrawer => '抽屉标签 22×14mm';

  @override
  String get labelDrawerSub => '名称 + DataMatrix';

  @override
  String get labelSpoolParam => '料盘 – 参数 12×40mm';

  @override
  String get labelSpoolParamSub => '文本 + DataMatrix';

  @override
  String get labelSpoolBarcode => '料盘 – 条码 12×40mm';

  @override
  String get labelSpoolBarcodeSub => 'Code128 条码';

  @override
  String get drawerLabelConfig => '抽屉标签配置';

  @override
  String get nameFontSize => '名称文字大小：';

  @override
  String get spoolLabelParams => '料盘标签上的参数';

  @override
  String get connecting => '正在连接打印机...';

  @override
  String get connected => '✅ 已连接';

  @override
  String connectionError(String error) {
    return '❌ 连接错误：$error';
  }

  @override
  String get disconnected => '已断开连接';

  @override
  String get selectLabelTypeWarning => '⚠️ 请至少选择一种标签类型';

  @override
  String get printing => '正在打印...';

  @override
  String get printingDrawerLabel => '正在打印抽屉标签...';

  @override
  String get printingSpoolLabels => '正在打印料盘标签...';

  @override
  String get printingParamLabel => '正在打印参数标签...';

  @override
  String get printingBarcodeLabel => '正在打印条码标签...';

  @override
  String get printDone => '✅ 已打印';

  @override
  String get disconnectPrinter => '断开打印机连接';

  @override
  String get connectPrinter => '连接打印机';

  @override
  String get stockTakingTitle => '库存盘点';

  @override
  String get saveCorrectionsTooltip => '保存修正';

  @override
  String get scanNextPart => '扫描下一个元件';

  @override
  String get scanIpnOrName => '扫描 IPN 或元件名称';

  @override
  String notFound(String raw) {
    return '未找到：$raw';
  }

  @override
  String noStorageLocations(String name) {
    return '$name：没有存储位置';
  }

  @override
  String alreadyOnList(String name, String location) {
    return '$name 已在列表中（$location）';
  }

  @override
  String get noDiscrepancies => '没有需要保存的差异';

  @override
  String get saveCorrectionsTitle => '保存修正？';

  @override
  String willUpdatePositions(int count) {
    return '将更新 $count 项。';
  }

  @override
  String savedWithErrors(int ok, int fail) {
    return '已保存：$ok，错误：$fail';
  }

  @override
  String chooseLocation(String name) {
    return '选择位置：$name';
  }

  @override
  String stockAmount(String amount) {
    return '库存：$amount';
  }

  @override
  String reviewTitle(int count) {
    return '审核（$count）';
  }

  @override
  String get reviewTitleEmpty => '元件审核';

  @override
  String get noPartsToReview => '没有需要审核的元件';

  @override
  String get noPartsWithoutIpnSelected => '所选元件均已有 IPN';

  @override
  String generatedIpnCount(int count) {
    return '已为 $count 个元件生成 IPN';
  }

  @override
  String generateIpnError(String error) {
    return 'IPN 生成错误：$error';
  }

  @override
  String get selectParts => '选择元件';

  @override
  String get assignLocationTitle => '分配位置';

  @override
  String get noReadyParts => '没有就绪的元件（需要 IPN + 位置）';

  @override
  String confirmErrors(String errors) {
    return '错误：$errors';
  }

  @override
  String confirmedPartsCount(int count) {
    return '已确认 $count 个元件';
  }

  @override
  String get selectLabelType => '选择标签类型';

  @override
  String printedLabelsCount(int count) {
    return '已打印 $count 个标签';
  }

  @override
  String get drawerLabel => '抽屉';

  @override
  String get spoolLabel => '料盘';

  @override
  String get generateIpnBtn => '生成 IPN';

  @override
  String get locationLabel => '位置';

  @override
  String get chooseDots => '选择…';

  @override
  String confirmedBanner(int count) {
    return '已确认：$count 个元件';
  }

  @override
  String get printerConnected => '已连接';

  @override
  String get noPrinter => '未连接打印机';

  @override
  String printLabelsCount(int count) {
    return '打印 $count 个标签';
  }

  @override
  String confirmReady(int count) {
    return '确认（$count）';
  }

  @override
  String get confirmSelected => '确认所选';

  @override
  String get ipnGeneratorTitle => 'IPN 生成器';

  @override
  String get allPartsHaveIpn => '所有元件均已有 IPN。';

  @override
  String get noPartsWithoutIpn => '没有缺少 IPN 的元件';

  @override
  String partsWithoutIpnCount(int count, int selected) {
    return '缺少 IPN 的元件：$count  •  已选择：$selected';
  }

  @override
  String get refreshListTooltip => '刷新列表';

  @override
  String get confirmIpnGenTitle => '确认生成 IPN';

  @override
  String get selectPartsToGenerate => '选择要生成 IPN 的元件';

  @override
  String generateIpnForCount(int count) {
    return '为 $count 个元件生成 IPN';
  }

  @override
  String savedIpnCount(int saved, int total) {
    return '✅ 已保存 IPN：$saved/$total';
  }

  @override
  String fetchError(String error) {
    return '❌ 获取错误：$error';
  }

  @override
  String get categoriesTitle => '分类';

  @override
  String get noCategories => '没有分类';

  @override
  String get noPartsInCategory => '此分类中没有元件';

  @override
  String errorText(String error) {
    return '错误：$error';
  }

  @override
  String get scanTitle => '扫描条码';

  @override
  String get selectCodeType => '选择条码类型';

  @override
  String scanMode(String mode) {
    return '模式：$mode';
  }

  @override
  String get invalidAmount => '无效的数量';

  @override
  String get paramRangeReadOnly => '范围值 — 请在 Part-DB 中编辑';

  @override
  String indexingParameters(int done, int total) {
    return '正在索引参数值 $done/$total…';
  }

  @override
  String get configOAuthReadOnly =>
      '⚠️ 已授予只读访问权限 — 修改库存、IPN 或参数将失败。请重新登录并选择编辑级别。';
}
