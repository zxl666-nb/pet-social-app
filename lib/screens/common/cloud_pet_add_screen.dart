import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class CloudPetAddScreen extends StatefulWidget {
  const CloudPetAddScreen({super.key});

  @override
  _CloudPetAddScreenState createState() => _CloudPetAddScreenState();
}

class _CloudPetAddScreenState extends State<CloudPetAddScreen> {
  final TextEditingController _nameController = TextEditingController();
  String _selectedPetType = '狗';
  String _selectedBreed = '拉布拉多';
  String _selectedAge = '1岁';
  String _selectedGender = '公';
  
  List<String> _petTypes = ['狗', '猫', '兔子', '仓鼠', '其他'];
  List<String> _dogBreeds = ['拉布拉多', '金毛', '柯基', '泰迪', '萨摩耶', '哈士奇', '德牧', '博美'];
  List<String> _catBreeds = ['英短', '美短', '布偶', '暹罗', '加菲', '金渐层', '银渐层', '缅因'];
  List<String> _otherBreeds = ['垂耳兔', '荷兰猪', '仓鼠', '龙猫', '其他'];
  List<String> _ages = ['1个月', '3个月', '6个月', '1岁', '2岁', '3岁', '5岁以上'];
  List<String> _genders = ['公', '母'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('添加云宠物'),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(FontAwesomeIcons.arrowLeft.asIconData),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 宠物信息表单
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.white,
              child: Column(
                children: [
                  // 宠物名称
                  _buildFormItem('宠物名称', TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      hintText: '请输入宠物名称',
                      border: InputBorder.none,
                    ),
                  )),
                  
                  // 宠物类型
                  _buildFormItem('宠物类型', DropdownButtonFormField(
                    value: _selectedPetType,
                    items: _petTypes.map((type) => DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    )).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedPetType = value!;
                        // 重置品种选择
                        if (value == '狗') {
                          _selectedBreed = '拉布拉多';
                        } else if (value == '猫') {
                          _selectedBreed = '英短';
                        } else {
                          _selectedBreed = _otherBreeds[0];
                        }
                      });
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                    ),
                  )),
                  
                  // 宠物品种
                  _buildFormItem('宠物品种', DropdownButtonFormField(
                    value: _selectedBreed,
                    items: _getBreedsByType(_selectedPetType).map((breed) => DropdownMenuItem(
                      value: breed,
                      child: Text(breed),
                    )).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedBreed = value!;
                      });
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                    ),
                  )),
                  
                  // 宠物年龄
                  _buildFormItem('宠物年龄', DropdownButtonFormField(
                    value: _selectedAge,
                    items: _ages.map((age) => DropdownMenuItem(
                      value: age,
                      child: Text(age),
                    )).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedAge = value!;
                      });
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                    ),
                  )),
                  
                  // 宠物性别
                  _buildFormItem('宠物性别', DropdownButtonFormField(
                    value: _selectedGender,
                    items: _genders.map((gender) => DropdownMenuItem(
                      value: gender,
                      child: Text(gender),
                    )).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedGender = value!;
                      });
                    },
                    decoration: InputDecoration(
                      border: InputBorder.none,
                    ),
                  )),
                ],
              ),
            ),
            
            // 宠物头像预览
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('宠物头像预览', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                  SizedBox(height: 16),
                  Center(
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(60),
                        image: DecorationImage(
                          image: NetworkImage(_getPetAvatar()),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // 确认按钮
            Container(
              margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              child: ElevatedButton(
                onPressed: _addCloudPet,
                child: Text('确认添加', style: TextStyle(fontSize: 16, color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFF6B81),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormItem(String title, Widget child) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            child: Text(title, style: TextStyle(fontSize: 16, color: Color(0xFF333333))),
          ),
          Expanded(child: child),
        ],
      ),
    );
  }

  List<String> _getBreedsByType(String type) {
    switch (type) {
      case '狗':
        return _dogBreeds;
      case '猫':
        return _catBreeds;
      default:
        return _otherBreeds;
    }
  }

  String _getPetAvatar() {
    String prompt = '';
    switch (_selectedPetType) {
      case '狗':
        prompt = '$_selectedBreed dog';
        break;
      case '猫':
        prompt = '$_selectedBreed cat';
        break;
      case '兔子':
        prompt = 'rabbit';
        break;
      case '仓鼠':
        prompt = 'hamster';
        break;
      default:
        prompt = 'pet animal';
    }
    return 'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=$prompt&image_size=square';
  }

  void _addCloudPet() {
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('请输入宠物名称')),
      );
      return;
    }

    // 创建新宠物数据
    final newPet = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'name': _nameController.text,
      'breed': _selectedBreed,
      'age': _selectedAge,
      'gender': _selectedGender,
      'avatar': _getPetAvatar(),
      'status': '健康',
      'lastFeed': '刚刚',
    };

    // 返回上一页并传递新宠物数据
    Navigator.pop(context, newPet);
  }
}
