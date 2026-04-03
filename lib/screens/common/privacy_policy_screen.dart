import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('隐私政策'),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(FontAwesomeIcons.arrowLeft.asIconData),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 政策标题
              Text('宠物社交隐私政策', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF333333)), textAlign: TextAlign.center),
              SizedBox(height: 24),
              
              // 政策内容
              _buildSection('一、隐私政策的接受', [
                '欢迎使用宠物社交应用（以下简称"本应用"）。本隐私政策旨在向您说明我们如何收集、使用、存储和保护您的个人信息。',
                '通过注册、登录或使用本应用，您表示您已阅读、理解并同意本隐私政策的内容。如果您不同意本隐私政策的任何条款，您应立即停止使用本应用。',
              ]),
              
              _buildSection('二、我们收集的信息', [
                '1. 个人信息：当您注册账户时，我们会收集您的手机号、密码等信息。',
                '2. 设备信息：我们会收集您的设备型号、操作系统版本、设备标识符等信息。',
                '3. 使用信息：我们会收集您使用本应用的行为数据，如浏览记录、点击记录、发布内容等。',
                '4. 位置信息：当您使用附近的人功能时，我们会收集您的地理位置信息。',
              ]),
              
              _buildSection('三、我们如何使用您的信息', [
                '1. 提供服务：我们使用您的信息来提供和维护本应用的功能，如账户管理、内容发布、社交互动等。',
                '2. 改善服务：我们使用您的信息来分析和改进本应用的性能和用户体验。',
                '3. 安全保障：我们使用您的信息来保护您的账户安全，防止欺诈和滥用。',
                '4. 个性化推荐：我们使用您的信息来为您推荐相关的内容和活动。',
                '5. 法律合规：我们可能根据法律法规的要求使用您的信息。',
              ]),
              
              _buildSection('四、我们如何存储您的信息', [
                '1. 存储方式：我们将您的信息存储在安全的服务器上，采取加密等安全措施保护您的信息。',
                '2. 存储期限：我们会在必要的范围内存储您的信息，当信息不再需要时，我们会删除或匿名化处理。',
                '3. 数据备份：我们会定期备份您的信息，以防止数据丢失。',
              ]),
              
              _buildSection('五、我们如何保护您的信息', [
                '1. 技术措施：我们采用加密、访问控制、防火墙等技术措施保护您的信息。',
                '2. 组织措施：我们建立了严格的信息安全管理制度，限制员工对您信息的访问权限。',
                '3. 法律措施：我们会根据法律法规的要求保护您的信息，对违反规定的行为采取法律行动。',
              ]),
              
              _buildSection('六、信息的共享与披露', [
                '1. 我们不会向第三方出售或出租您的个人信息。',
                '2. 在以下情况下，我们可能会共享您的信息：',
                '   - 获得您的明确同意；',
                '   - 遵守法律法规的要求；',
                '   - 保护我们的合法权益；',
                '   - 与我们的关联公司共享，以提供更好的服务。',
              ]),
              
              _buildSection('七、您的权利', [
                '1. 访问权：您有权访问和查看您的个人信息。',
                '2. 修改权：您有权修改和更新您的个人信息。',
                '3. 删除权：您有权要求我们删除您的个人信息。',
                '4. 撤回同意：您有权撤回对我们收集和使用您信息的同意。',
              ]),
              
              _buildSection('八、儿童隐私保护', [
                '本应用不面向未满13周岁的儿童。如果我们发现儿童使用本应用，我们会立即删除相关信息。',
              ]),
              
              _buildSection('九、隐私政策的修改', [
                '我们有权根据法律法规的变化或业务发展需要修改本隐私政策。修改后的隐私政策将在本应用上公布，您继续使用本应用即表示接受修改后的隐私政策。',
              ]),
              
              _buildSection('十、联系我们', [
                '如果您对本隐私政策有任何疑问或建议，请通过以下方式联系我们：',
                ' - 邮箱：privacy@petsocial.com',
                ' - 电话：400-123-4567',
              ]),
              
              SizedBox(height: 40),
              
              // 生效日期
              Text('生效日期：2024年1月1日', style: TextStyle(fontSize: 14, color: Color(0xFF666666)), textAlign: TextAlign.center),
              
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<String> content) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
          SizedBox(height: 8),
          ...content.map((item) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              child: Text(item, style: TextStyle(fontSize: 14, color: Color(0xFF666666), height: 1.5)),
            );
          }).toList(),
        ],
      ),
    );
  }
}
