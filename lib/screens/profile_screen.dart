import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    // استخدام Directionality للتأكد من أن التصميم يدعم اللغة العربية (من اليمين لليسار) بشكل مستقل
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F9FC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black54),
            onPressed: () {},
          ),
          title: const Text(
            'Precision Flow',
            style: TextStyle(
              color: Color(0xFF2B66D6),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.grey[300],
                backgroundImage: const NetworkImage('https://via.placeholder.com/150'), // شعار التطبيق العلوي
              ),
            )
          ],
        ),
        body: Stack(
          children: [
            // 1. الخلفية العلوية (البانر الأزرق الفاتح)
            Container(
              height: screenSize.height * 0.16,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage('https://via.placeholder.com/600x300'), // استبدلها بصورة الصناديق الزرقاء
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // 2. المحتوى القابل للتمرير
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  SizedBox(height: screenSize.height * 0.08),

                  // الصورة الشخصية مع شارة التوثيق الزرقاء
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: const CircleAvatar(
                          radius: 55,
                          backgroundColor: Color(0xFF041C24),
                          child: Icon(Icons.blur_on, size: 50, color: Colors.cyanAccent),
                        ),
                      ),
                      // شارة التوثيق
                      Positioned(
                        right: 4,
                        bottom: 4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Color(0xFF1E6DEB),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.verified,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 12),

                  // الاسم والوظيفة
                  const Text(
                    'أحمد محمود',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'مندوب توصيل معتمد',
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF1E6DEB),
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // قسم الإحصائيات (التقييم، الرحلات، نسبة الرضا)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatItem('4.9', 'التقييم العام'),
                        _buildDivider(),
                        _buildStatItem('+1.2k', 'رحلة مكتملة'),
                        _buildDivider(),
                        _buildStatItem('98%', 'نسبة الرضا'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // عنوان آراء العملاء
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'آراء العملاء',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Row(
                            children: [
                              Text(
                                'عرض الكل',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF1E6DEB),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(Icons.arrow_forward_ios, size: 12, color: Color(0xFF1E6DEB)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // قائمة التعليقات والآراء
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      children: [
                        _buildReviewCard(
                          name: 'سارة خالد',
                          time: 'منذ ساعتين',
                          rating: '5.0',
                          review: 'توصيل سريع جداً وأمانة في التعامل، وصل الطرد في حالة ممتازة وكان المندوب لبقاً ومحترفاً للغاية. شكراً لكم على الخدمة الراقية.',
                          isVerified: true,
                        ),
                        _buildReviewCard(
                          name: 'محمد العتيبي',
                          time: 'أمس',
                          rating: '4.8',
                          review: 'تجربة رائعة مع الأخ أحمد، دقة في المواعيد وحرص على سلامة الأغراض الحساسة. أنصح بالتعامل معه دائماً.',
                          isVerified: false,
                        ),
                        _buildReviewCard(
                          name: 'ليلى إبراهيم',
                          time: 'منذ يومين',
                          rating: '5.0',
                          review: 'وصل الطرد في زمن قياسي، التعامل كان راقٍ جداً والتغليف كان ممتازاً. المندوب تعامله محترم جداً.',
                          isVerified: false,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100), // مساحة إضافية حتى لا يختفي المحتوى تحت شريط التنقل السفلي
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: _buildBottomNavigationBar(),
      ),
    );
  }

  // ودجت فرعي لبناء عناصر الإحصائيات
  Widget _buildStatItem(String value, String title) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  // الفاصل الرأسي بين الإحصائيات
  Widget _buildDivider() {
    return Container(
      height: 30,
      width: 1,
      color: Colors.grey.withOpacity(0.3),
    );
  }

  // ودجت فرعي لبناء كروت آراء العملاء
  Widget _buildReviewCard({
    required String name,
    required String time,
    required String rating,
    required String review,
    required bool isVerified,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.brown[200],
                child: const Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                        if (isVerified) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE3EDFF),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'موثق',
                              style: TextStyle(
                                fontSize: 10,
                                color: Color(0xFF1E6DEB),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        ]
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          rating,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '•  $time',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            review,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // شريط التنقل السفلي المخصص (Bottom Navigation Bar)
  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          )
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_outlined, 'الرئيسية', false),
              _buildNavItem(Icons.inventory_2_outlined, 'الطلبات', false),
              _buildNavItem(Icons.add_circle_outline, 'إضافة', false),
              _buildNavItem(Icons.notifications_none, 'التنبيهات', false),
              _buildNavItem(Icons.person, 'الملف الشخصي', true), // الزر النشط حالياً
            ],
          ),
        ),
      ),
    );
  }

  // تصميم عناصر شريط التنقل (النشط وغير النشط)
  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    if (isActive) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFE3EDFF),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF1E6DEB), size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF1E6DEB),
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      );
    } else {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.grey[400], size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 11,
            ),
          ),
        ],
      );
    }
  }
}