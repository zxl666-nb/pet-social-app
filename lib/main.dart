import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart' as provider;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wechat_kit/wechat_kit.dart';
import 'package:tencent_kit/tencent_kit.dart';
import 'package:pet_social_app/services/firebase_service.dart';
import 'package:pet_social_app/providers/user_provider.dart';
import 'package:pet_social_app/providers/dynamic_provider.dart';
import 'package:pet_social_app/providers/address_provider.dart';
import 'package:pet_social_app/providers/follow_provider.dart';
import 'package:pet_social_app/providers/cloud_pet_provider.dart';
import 'package:pet_social_app/providers/chat_provider.dart';
import 'package:pet_social_app/providers/message_provider.dart';
import 'package:pet_social_app/providers/background_provider.dart';
import 'package:pet_social_app/providers/theme_provider.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/utils/colors.dart';
import 'package:pet_social_app/screens/home/home_screen.dart';
import 'package:pet_social_app/screens/auth/login_screen.dart';
import 'package:pet_social_app/screens/common/activity_list_screen.dart';
import 'package:pet_social_app/screens/common/activity_detail_screen.dart';
import 'package:pet_social_app/screens/common/ai_health_screen.dart';
import 'package:pet_social_app/screens/common/ar_map_screen.dart';
import 'package:pet_social_app/screens/common/cart_screen.dart';
import 'package:pet_social_app/screens/common/category_goods_screen.dart';
import 'package:pet_social_app/screens/common/dynamic_detail_screen.dart';
import 'package:pet_social_app/screens/common/encyclopedia_screen.dart';
import 'package:pet_social_app/screens/common/friend_home_screen.dart';
import 'package:pet_social_app/screens/common/goods_detail_screen.dart';
import 'package:pet_social_app/screens/common/knowledge_detail_screen.dart';
import 'package:pet_social_app/screens/common/local_service_screen.dart';
import 'package:pet_social_app/screens/common/lost_adopt_home_screen.dart';
import 'package:pet_social_app/screens/common/lost_pet_screen.dart';
import 'package:pet_social_app/screens/common/mall_screen.dart';
import 'package:pet_social_app/screens/common/message_screen.dart';
import 'package:pet_social_app/screens/common/nearby_friends_screen.dart';
import 'package:pet_social_app/screens/common/order_detail_screen.dart';
import 'package:pet_social_app/screens/common/order_list_screen.dart';
import 'package:pet_social_app/screens/common/pay_result_screen.dart';
import 'package:pet_social_app/screens/common/pay_screen.dart';
import 'package:pet_social_app/screens/common/profile_screen.dart';
import 'package:pet_social_app/screens/common/publish_screen.dart';
import 'package:pet_social_app/screens/common/publish_select_screen.dart';
import 'package:pet_social_app/screens/common/search_screen.dart';
import 'package:pet_social_app/screens/common/training_class_screen.dart';
import 'package:pet_social_app/screens/common/topic_detail_screen.dart';
import 'package:pet_social_app/screens/common/topic_list_screen.dart';
import 'package:pet_social_app/screens/common/notification_screen.dart';
import 'package:pet_social_app/screens/common/chat_screen.dart';
import 'package:pet_social_app/screens/common/points_mall_screen.dart';
import 'package:pet_social_app/screens/common/pet_detail_screen.dart';
import 'package:pet_social_app/screens/common/pet_manage_screen.dart';
import 'package:pet_social_app/screens/common/settings_screen.dart';
import 'package:pet_social_app/screens/common/address_management_screen.dart';
import 'package:pet_social_app/screens/common/privacy_settings_screen.dart';
import 'package:pet_social_app/screens/common/notification_settings_screen.dart';
import 'package:pet_social_app/screens/common/language_settings_screen.dart';
import 'package:pet_social_app/screens/common/theme_settings_screen.dart';
import 'package:pet_social_app/screens/common/background_settings_screen.dart';
import 'package:pet_social_app/screens/common/download_settings_screen.dart';
import 'package:pet_social_app/screens/common/about_screen.dart';
import 'package:pet_social_app/screens/common/help_screen.dart';
import 'package:pet_social_app/screens/common/terms_screen.dart';
import 'package:pet_social_app/screens/common/privacy_policy_screen.dart';
import 'package:pet_social_app/screens/common/blacklist_screen.dart';
import 'package:pet_social_app/screens/common/cloud_pet_screen.dart';
import 'package:pet_social_app/screens/common/cloud_pet_detail_screen.dart';
import 'package:pet_social_app/screens/common/profile_edit_screen.dart';
import 'package:pet_social_app/screens/common/address_add_screen.dart';
import 'package:pet_social_app/screens/common/following_list_screen.dart';
import 'package:pet_social_app/screens/common/followers_list_screen.dart';
import 'package:pet_social_app/screens/common/cloud_pet_add_screen.dart';
import 'package:pet_social_app/screens/common/lost_pet_publish_screen.dart';
import 'package:pet_social_app/screens/common/activity_publish_screen.dart';
import 'package:pet_social_app/screens/auth/account_login_screen.dart';
import 'package:pet_social_app/screens/auth/switch_account_screen.dart';
import 'package:pet_social_app/screens/auth/register_screen.dart';
import 'package:pet_social_app/screens/auth/interest_selection_screen.dart';

// 第三方应用AppID
const String WECHAT_APP_ID = 'your_wechat_app_id';
const String QQ_APP_ID = 'your_qq_app_id';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 初始化Firebase（非阻塞）
  FirebaseService.initializeFirebase().catchError((e) {
    print('Firebase初始化失败: $e');
  });
  
  try {
    // 初始化微信SDK
    await Wechat.instance.registerApp(
      appId: WECHAT_APP_ID,
      universalLink: 'https://your-universal-link.com/wechat', // 替换为你的Universal Link
    );
    print('微信SDK初始化成功');
  } catch (e) {
    print('微信SDK初始化失败: $e');
  }
  
  try {
    // 初始化QQ SDK
    await Tencent.instance.registerApp(
      appId: QQ_APP_ID,
    );
    print('QQ SDK初始化成功');
  } catch (e) {
    print('QQ SDK初始化失败: $e');
  }
  
  // 申请权限，访问设备上的应用以便获取微信和QQ的用户数据
  // 在实际应用中，这里需要使用 permission_handler 插件来申请权限
  // 例如：await Permission.manageExternalStorage.request();
  // 由于是模拟环境，这里仅做示意
  print('正在申请访问设备应用的权限...');
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    
    return provider.MultiProvider(
      providers: [
        provider.ChangeNotifierProvider(create: (_) => UserProvider()),
        provider.ChangeNotifierProvider(create: (_) => DynamicProvider()),
        provider.ChangeNotifierProvider(create: (_) => AddressProvider()),
        provider.ChangeNotifierProvider(create: (_) => FollowProvider()),
        provider.ChangeNotifierProvider(create: (_) => CloudPetProvider()),
        provider.ChangeNotifierProvider(create: (_) => ChatProvider()),
        provider.ChangeNotifierProvider(create: (_) => MessageProvider()),
        provider.ChangeNotifierProvider(create: (_) => BackgroundProvider()),
      ],
      child: MaterialApp(
        title: '宠物社交App',
        debugShowCheckedModeBanner: false,
        theme: theme,
        initialRoute: '/',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(builder: (context) => MainContainer());
            case '/login':
              final args = settings.arguments as Map<String, dynamic>?;
              return MaterialPageRoute(
                builder: (context) => LoginScreen(returnRoute: args?['returnRoute']),
              );
            case '/register':
              return MaterialPageRoute(builder: (context) => RegisterScreen());
            case '/interest/selection':
              return MaterialPageRoute(builder: (context) => InterestSelectionScreen());
            case '/publish/select':
              return MaterialPageRoute(builder: (context) => PublishSelectScreen());
            default:
              return MaterialPageRoute(builder: (context) => MainContainer());
          }
        },
      ),
    );
  }
}

class MainContainer extends StatefulWidget {
  const MainContainer({super.key});

  @override
  _MainContainerState createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer> {
  int _currentIndex = 0;
  final List<GlobalKey<NavigatorState>> _navigatorKeys = [
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];

  @override
  Widget build(BuildContext context) {
    return provider.Consumer<BackgroundProvider>(
      builder: (context, backgroundProvider, child) {
        return Scaffold(
          body: Stack(
            children: [
              // 背景图
              Positioned.fill(
                child: backgroundProvider.appBackgroundImage != null
                    ? Image.network(
                        backgroundProvider.appBackgroundImage!,
                        fit: BoxFit.cover,
                        // 添加透明度，使背景图不影响内容可读性
                        color: Color.fromARGB(30, 255, 255, 255),
                        colorBlendMode: BlendMode.overlay,
                      )
                    : Image.network(
                        'https://picsum.photos/1080/1920?random=100',
                        fit: BoxFit.cover,
                        // 添加透明度，使背景图不影响内容可读性
                        color: Color.fromARGB(30, 255, 255, 255),
                        colorBlendMode: BlendMode.overlay,
                      ),
              ),
              // 主内容
              SafeArea(
                child: IndexedStack(
                  index: _currentIndex,
                  children: [
                    _buildNavigator(_navigatorKeys[0], HomeScreen(), [
                      '/dynamic/detail',
                      '/activity/list',
                      '/activity/detail',
                      '/lost/pet',
                      '/lost/adopt/home',
                      '/topic/list',
                      '/topic/detail',
                      '/ai/health',
                      '/ar/map',
                      '/encyclopedia',
                      '/knowledge/detail',
                      '/nearby/friends',
                      '/friend/home',
                      '/training/class',
                      '/search',
                      '/notification',
                      '/points/mall',
                      '/publish',
                    ]),
                    _buildNavigator(_navigatorKeys[1], MallScreen(), [
                      '/category/goods',
                      '/goods/detail',
                      '/cart',
                      '/local/service',
                      '/pay',
                      '/pay/result',
                      '/order/list',
                      '/order/detail',
                    ]),
                    Container(), // 发布按钮
                    _buildNavigator(_navigatorKeys[3], MessageScreen(), [
                      '/chat',
                    ]),
                    _buildNavigator(_navigatorKeys[4], ProfileScreen(), [
                      '/pet/detail',
                      '/pet/manage',
                      '/settings',
                      '/settings/address',
                      '/login/account',
                      '/login/switch',
                      '/following/list',
                      '/followers/list',
                    ]),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: _currentIndex,
            onTap: (index) {
              if (index == 2) {
                // 发布按钮特殊处理
                Navigator.pushNamed(context, '/publish/select');
              } else if (index != _currentIndex) {
                setState(() {
                  _currentIndex = index;
                });
              }
            },
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.textTertiary,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            iconSize: 22,
            elevation: 8,
            backgroundColor: AppColors.cardBackground.withOpacity(0.95),
            items: [
              BottomNavigationBarItem(
                icon: Container(
                  padding: EdgeInsets.only(bottom: 2),
                  child: Icon(FontAwesomeIcons.house.asIconData),
                ),
                label: '首页',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: EdgeInsets.only(bottom: 2),
                  child: Icon(FontAwesomeIcons.bagShopping.asIconData),
                ),
                label: '商城',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  width: 48,
                  height: 48,
                  margin: EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.4),
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(FontAwesomeIcons.circlePlus.asIconData, color: Colors.white, size: 28),
                ),
                label: '发布',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: EdgeInsets.only(bottom: 2),
                  child: Icon(FontAwesomeIcons.comment.asIconData),
                ),
                label: '消息',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: EdgeInsets.only(bottom: 2),
                  child: Icon(FontAwesomeIcons.user.asIconData),
                ),
                label: '我的',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNavigator(GlobalKey<NavigatorState> key, Widget initialScreen, List<String> routes) {
    return Navigator(
      key: key,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        Widget child = initialScreen;
        
        // 需要登录的页面
        final List<String> needLoginRoutes = [
          '/cart',
          '/pay',
          '/order/list',
          '/order/detail',
          '/settings/address',
          '/settings/privacy',
          '/cloud/pet',
          '/cloud/pet/detail',
          '/cloud/pet/add',
          '/profile/edit',
          '/settings/address/add',
          '/following/list',
          '/followers/list',
          '/pet/detail',
          '/pet/manage',
          '/chat',
        ];
        
        // 检查是否需要登录
        if (needLoginRoutes.contains(settings.name)) {
          // 使用全局context来获取UserProvider，避免key.currentContext可能为null的问题
          final userProvider = provider.Provider.of<UserProvider>(context, listen: false);
          if (!userProvider.isLoggedIn) {
            // 未登录，跳转到登录页面
            // 保存当前路由信息，以便登录后返回
            return MaterialPageRoute(
              builder: (context) => LoginScreen(returnRoute: settings.name),
              settings: settings,
            );
          }
        }
        
        switch (settings.name) {
          case '/':
            child = initialScreen;
            break;
          case '/dynamic/detail':
            child = DynamicDetailScreen(dynamicData: (settings.arguments as Map?)?['dynamicData']);
            break;
          case '/activity/list':
            child = ActivityListScreen();
            break;
          case '/activity/detail':
            child = ActivityDetailScreen(activityId: (settings.arguments as Map?)?['activityId'] ?? '1');
            break;
          case '/lost/pet':
            child = LostPetScreen();
            break;
          case '/lost/adopt/home':
            child = LostAdoptHomeScreen();
            break;
          case '/category/goods':
            final args = settings.arguments as Map?;
            child = CategoryGoodsScreen(category: args?['category']);
            break;
          case '/goods/detail':
            child = GoodsDetailScreen();
            break;
          case '/cart':
            child = CartScreen();
            break;
          case '/local/service':
            child = LocalServiceScreen();
            break;
          case '/pay':
            child = PayScreen();
            break;
          case '/pay/result':
            child = PayResultScreen();
            break;
          case '/order/list':
            final args = settings.arguments as Map?;
            child = OrderListScreen(status: args?['status']);
            break;
          case '/order/detail':
            child = OrderDetailScreen();
            break;
          case '/topic/list':
            child = TopicListScreen();
            break;
          case '/topic/detail':
            child = TopicDetailScreen(topicTitle: '# 春季宠物过敏预防');
            break;
          case '/ai/health':
            child = AiHealthScreen();
            break;
          case '/ar/map':
            child = ArMapScreen();
            break;
          case '/encyclopedia':
            child = EncyclopediaScreen();
            break;
          case '/knowledge/detail':
            child = KnowledgeDetailScreen();
            break;
          case '/nearby/friends':
            child = NearbyFriendsScreen();
            break;
          case '/friend/home':
            child = FriendHomeScreen();
            break;
          case '/training/class':
            child = TrainingClassScreen();
            break;
          case '/search':
            child = SearchScreen();
            break;
          case '/notification':
            child = NotificationScreen();
            break;
          case '/points/mall':
            child = PointsMallScreen();
            break;
          case '/publish':
            child = PublishScreen();
            break;
          case '/publish/select':
            child = PublishSelectScreen();
            break;
          case '/chat':
            child = ChatScreen(userName: '宠物爱好者', userAvatar: 'https://picsum.photos/200/200?random=50');
            break;
          case '/pet/detail':
            child = PetDetailScreen(petId: (settings.arguments as Map?)?['petId'] ?? '1');
            break;
          case '/pet/manage':
            child = PetManageScreen();
            break;
          case '/settings':
            child = SettingsScreen();
            break;
          case '/settings/address':
            child = AddressManagementScreen();
            break;
          case '/login/account':
            child = AccountLoginScreen();
            break;
          case '/login/switch':
            child = SwitchAccountScreen();
            break;
          case '/lost/pet/publish':
            child = LostPetPublishScreen();
            break;
          case '/activity/publish':
            child = ActivityPublishScreen();
            break;
          case '/settings/privacy':
            child = PrivacySettingsScreen();
            break;
          case '/settings/notification':
            child = NotificationSettingsScreen();
            break;
          case '/settings/language':
            child = LanguageSettingsScreen();
            break;
          case '/settings/theme':
            child = ThemeSettingsScreen();
            break;
          case '/settings/background':
            child = BackgroundSettingsScreen();
            break;
          case '/settings/download':
            child = DownloadSettingsScreen();
            break;
          case '/settings/about':
            child = AboutScreen();
            break;
          case '/settings/help':
            child = HelpScreen();
            break;
          case '/settings/terms':
            child = TermsScreen();
            break;
          case '/settings/privacy_policy':
            child = PrivacyPolicyScreen();
            break;
          case '/settings/privacy/blacklist':
            child = BlacklistScreen();
            break;
          case '/cloud/pet':
            child = CloudPetScreen();
            break;
          case '/cloud/pet/detail':
            child = CloudPetDetailScreen();
            break;
          case '/cloud/pet/add':
            child = CloudPetAddScreen();
            break;
          case '/profile/edit':
            child = ProfileEditScreen();
            break;
          case '/settings/address/add':
            child = AddressAddScreen();
            break;
          case '/settings/address/edit':
            child = Container();
            break;
          case '/following/list':
            final args = settings.arguments as Map?;
            child = FollowingListScreen(userId: args?['userId'] ?? 'current_user');
            break;
          case '/followers/list':
            final args = settings.arguments as Map?;
            child = FollowersListScreen(userId: args?['userId'] ?? 'current_user');
            break;
          default:
            // 如果路由不存在，返回初始页面
            child = initialScreen;
            break;
        }
        
        return MaterialPageRoute(
          builder: (context) => child,
          settings: settings,
        );
      },
    );
  }
}