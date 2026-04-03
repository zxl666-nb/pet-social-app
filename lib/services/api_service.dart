import 'package:dio/dio.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.petsocial.com', // 模拟API地址
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ),
  );

  // 获取动态列表
  static Future<Response> getDynamicList() async {
    try {
      return await _dio.get('/dynamics');
    } catch (e) {
      // 模拟数据
      return Response(
        requestOptions: RequestOptions(path: '/dynamics'),
        data: {
          'code': 200,
          'data': [
            {
              'id': '1',
              'avatar': 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=user%20avatar%201&image_size=square',
              'username': '宠物爱好者',
              'time': '2小时前',
              'location': '北京朝阳',
              'content': '今天带狗狗去公园玩，它玩得可开心了！',
              'images': [
                'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=dog%20in%20park&image_size=square',
                'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=happy%20dog&image_size=square',
              ],
              'likeCount': 128,
              'commentCount': 36,
            },
            {
              'id': '2',
              'avatar': 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=user%20avatar%202&image_size=square',
              'username': '猫咪控',
              'time': '5小时前',
              'location': '上海浦东',
              'content': '我家猫咪今天又调皮了，把我的杯子打翻了！',
              'images': [
                'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=naughty%20cat&image_size=square',
              ],
              'likeCount': 89,
              'commentCount': 24,
            },
          ],
        },
      );
    }
  }

  // 发布动态
  static Future<Response> publishDynamic(Map<String, dynamic> data) async {
    try {
      return await _dio.post('/dynamics', data: data);
    } catch (e) {
      // 模拟数据
      return Response(
        requestOptions: RequestOptions(path: '/dynamics'),
        data: {
          'code': 200,
          'message': '发布成功',
        },
      );
    }
  }

  // 登录
  static Future<Response> login(String phone, String password) async {
    try {
      return await _dio.post('/login', data: {'phone': phone, 'password': password});
    } catch (e) {
      // 模拟数据
      return Response(
        requestOptions: RequestOptions(path: '/login'),
        data: {
          'code': 200,
          'message': '登录成功',
          'data': {
            'token': 'mock_token_123456',
            'user': {
              'id': '1',
              'username': '宠物爱好者',
              'avatar': 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=user%20avatar%201&image_size=square',
            },
          },
        },
      );
    }
  }

  // 注册
  static Future<Response> register(String phone, String password) async {
    try {
      return await _dio.post('/register', data: {'phone': phone, 'password': password});
    } catch (e) {
      // 模拟数据
      return Response(
        requestOptions: RequestOptions(path: '/register'),
        data: {
          'code': 200,
          'message': '注册成功',
          'data': {
            'token': 'mock_token_789012',
            'user': {
              'id': '2',
              'username': '新用户',
              'avatar': 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=user%20avatar%20new&image_size=square',
            },
          },
        },
      );
    }
  }
}
