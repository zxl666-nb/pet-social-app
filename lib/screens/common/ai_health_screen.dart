import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AiHealthScreen extends StatefulWidget {
  const AiHealthScreen({super.key});

  @override
  _AiHealthScreenState createState() => _AiHealthScreenState();
}

class _AiHealthScreenState extends State<AiHealthScreen> {
  bool isUploadPhoto = true;
  String? uploadedImage;
  TextEditingController symptomController = TextEditingController();
  bool showResult = false;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    bool canSubmit = (isUploadPhoto && uploadedImage != null) || (!isUploadPhoto && symptomController.text.isNotEmpty);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Column(
        children: [
          // 顶部标题栏
          Container(
            padding: EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Center(
                    child: Text('AI 健康助手', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                SizedBox(width: 48), // 为了让标题居中
              ],
            ),
          ),
          // 内容
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  // 问诊方式切换
                  Container(
                    margin: EdgeInsets.only(bottom: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isUploadPhoto = true;
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                border: Border(bottom: BorderSide(
                                  color: isUploadPhoto ? Colors.blue : Colors.grey.shade200,
                                  width: 2,
                                )),
                              ),
                              child: Text('上传照片', style: TextStyle(
                                color: isUploadPhoto ? Colors.blue : Colors.grey,
                                fontWeight: isUploadPhoto ? FontWeight.bold : FontWeight.normal,
                              )),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isUploadPhoto = false;
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                border: Border(bottom: BorderSide(
                                  color: !isUploadPhoto ? Colors.blue : Colors.grey.shade200,
                                  width: 2,
                                )),
                              ),
                              child: Text('描述症状', style: TextStyle(
                                color: !isUploadPhoto ? Colors.blue : Colors.grey,
                                fontWeight: !isUploadPhoto ? FontWeight.bold : FontWeight.normal,
                              )),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // 问诊操作区
                  if (isUploadPhoto)
                    _buildUploadPhotoSection()
                  else
                    _buildSymptomDescriptionSection(),
                  
                  // 问诊结果区
                  if (showResult)
                    _buildResultSection(),
                ],
              ),
            ),
          ),
          
          // 提交按钮
          Container(
            margin: EdgeInsets.all(16),
            height: 56,
            child: ElevatedButton(
              onPressed: canSubmit ? _submitRequest : null,
              child: isLoading ? 
                CircularProgressIndicator(color: Colors.white) : 
                Text('提交', style: TextStyle(fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: canSubmit ? Colors.blue : Colors.grey.shade300,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadPhotoSection() {
    return Container(
      width: 200,
      height: 150,
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: uploadedImage != null ?
        Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              uploadedImage!,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error, size: 48, color: Colors.red),
                      Text('图片加载失败', style: TextStyle(color: Colors.red)),
                    ],
                  ),
                );
              },
            ),
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    uploadedImage = null;
                  });
                },
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.close, size: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ) :
        GestureDetector(
          onTap: () {
            // 弹出权限弹窗（相机 / 相册）
            showModalBottomSheet(
              context: context,
              builder: (context) {
                return Container(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: Icon(Icons.camera),
                        title: Text('相机'),
                        onTap: () {
                          Navigator.pop(context);
                          // 调用相机
                          _simulateImageUpload();
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.photo_library),
                        title: Text('相册'),
                        onTap: () {
                          Navigator.pop(context);
                          // 调用相册
                          _simulateImageUpload();
                        },
                      ),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('取消'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade200,
                          foregroundColor: Colors.black,
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.camera_alt, size: 24, color: Colors.grey),
              SizedBox(height: 8),
              Text('点击上传照片', style: TextStyle(fontSize: 14, color: Colors.grey)),
            ],
          ),
        ),
    );
  }

  Widget _buildSymptomDescriptionSection() {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      child: TextField(
        controller: symptomController,
        maxLines: 4,
        decoration: InputDecoration(
          hintText: '描述宠物症状（如：呕吐、腹泻）',
          hintStyle: TextStyle(color: Colors.grey),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          contentPadding: EdgeInsets.all(12),
        ),
      ),
    );
  }

  Widget _buildResultSection() {
    return Container(
      margin: EdgeInsets.only(top: 20),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            spreadRadius: 1,
            blurRadius: 3,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('AI 诊断', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          Text('根据您提供的信息，您的宠物可能患有轻微的消化不良。', style: TextStyle(fontSize: 14)),
          SizedBox(height: 16),
          Text('护理建议', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('1. 给宠物提供清淡的饮食，避免油腻食物', style: TextStyle(fontSize: 14)),
          Text('2. 确保宠物充分休息', style: TextStyle(fontSize: 14)),
          Text('3. 观察宠物的症状是否有改善', style: TextStyle(fontSize: 14)),
          SizedBox(height: 16),
          Text('就医提示', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
          SizedBox(height: 8),
          Text('如果症状持续超过24小时，建议立即带宠物就医。', style: TextStyle(fontSize: 14, color: Colors.red)),
          SizedBox(height: 20),
          Text('推荐医院', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(3, (index) => _buildHospitalCard(index)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHospitalCard(int index) {
    List<String> hospitals = [
      '宠物友好医院',
      '爱心宠物医院',
      '专业宠物诊所',
    ];
    List<String> addresses = [
      '北京市朝阳区建国路88号',
      '北京市海淀区中关村大街1号',
      '北京市东城区王府井大街100号',
    ];
    
    return GestureDetector(
      onTap: () {
        // 跳转手机地图，导航至该医院
        print('导航至 ${hospitals[index]}');
      },
      child: Container(
        margin: EdgeInsets.only(right: 12),
        width: 200,
        height: 80,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(hospitals[index], style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(addresses[index], style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  void _simulateImageUpload() {
    // 模拟上传图片
    setState(() {
      uploadedImage = 'https://picsum.photos/400/300?random=50';
    });
  }

  void _submitRequest() {
    setState(() {
      isLoading = true;
    });
    
    // 模拟网络请求
    Future.delayed(Duration(seconds: 3), () {
      setState(() {
        isLoading = false;
        showResult = true;
      });
    });
  }
}