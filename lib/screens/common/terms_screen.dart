import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('用户协议'),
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
              // 协议标题
              Text('宠物社交用户协议', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF333333)), textAlign: TextAlign.center),
              SizedBox(height: 24),
              
              // 协议内容
              _buildSection('一、协议的接受', [
                '欢迎使用宠物社交应用（以下简称"本应用"）。本协议是您与宠物社交科技有限公司（以下简称"我们"）之间关于使用本应用的法律协议。',
                '通过注册、登录或使用本应用，您表示您已阅读、理解并同意受本协议的约束。如果您不同意本协议的任何条款，您应立即停止使用本应用。',
              ]),
              
              _buildSection('二、账户注册与管理', [
                '1. 您需要注册一个账户才能使用本应用的全部功能。注册时，您应提供真实、准确、完整的个人信息，并在信息变更时及时更新。',
                '2. 您应妥善保管您的账户密码，对使用您账户进行的所有操作负责。如发现账户被他人非法使用，应立即通知我们。',
                '3. 我们有权根据法律法规的要求或基于安全考虑，暂停或终止您的账户。',
              ]),
              
              _buildSection('三、用户行为规范', [
                '1. 您在使用本应用时应遵守法律法规，不得利用本应用从事违法违规活动。',
                '2. 您不得发布、传播任何违法、有害、侮辱、诽谤、淫秽、暴力等内容。',
                '3. 您不得侵犯他人的知识产权、隐私权等合法权益。',
                '4. 您不得干扰本应用的正常运行，不得进行任何可能影响本应用性能的行为。',
              ]),
              
              _buildSection('四、内容规范', [
                '1. 您在本应用上发布的内容应符合法律法规和社会公德，不得含有违法或不良信息。',
                '2. 您对自己发布的内容承担全部责任，我们不承担任何法律责任。',
                '3. 我们有权对您发布的内容进行审核，对于违反规定的内容，我们有权删除或屏蔽。',
              ]),
              
              _buildSection('五、知识产权', [
                '1. 本应用及其相关的所有知识产权均归我们所有。',
                '2. 未经我们授权，您不得复制、修改、分发、销售、出租本应用的任何部分。',
                '3. 您在本应用上发布的内容的知识产权归您所有，但您授予我们在全球范围内、免费、非独占的使用权，用于展示、传播和推广您的内容。',
              ]),
              
              _buildSection('六、免责声明', [
                '1. 本应用仅作为用户交流的平台，我们不对用户发布内容的真实性、准确性负责。',
                '2. 我们不对因网络故障、系统故障等不可抗力因素导致的服务中断或数据丢失承担责任。',
                '3. 我们不对用户之间因使用本应用而产生的纠纷承担责任。',
              ]),
              
              _buildSection('七、协议的修改', [
                '我们有权根据法律法规的变化或业务发展需要修改本协议。修改后的协议将在本应用上公布，您继续使用本应用即表示接受修改后的协议。',
              ]),
              
              _buildSection('八、协议的终止', [
                '1. 您可以随时停止使用本应用，注销您的账户。',
                '2. 如果您违反本协议的任何条款，我们有权暂停或终止您的账户，停止向您提供服务。',
              ]),
              
              _buildSection('九、法律适用与争议解决', [
                '本协议的订立、执行、解释及争议的解决均适用中华人民共和国法律。如就本协议发生任何争议，双方应友好协商解决；协商不成的，任何一方均有权向有管辖权的人民法院提起诉讼。',
              ]),
              
              _buildSection('十、其他', [
                '本协议自您注册或使用本应用之日起生效，具有法律效力。',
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
