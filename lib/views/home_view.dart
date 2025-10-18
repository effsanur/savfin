import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome message section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome title with emoji
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Hoş geldin, Ahmet!',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              '👏',
                              style: TextStyle(fontSize: 24),
                            ),
                          ],
                        ),
                        // Profil ikonu
                        GestureDetector(
                          onTap: () {
                            context.go('/profile');
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  spreadRadius: 2,
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.person,
                              color: Colors.grey[600],
                              size: 24,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Progress message
                    Text(
                      'Bu ay harika ilerliyorsun. İşte finansal durumun:',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey[600],
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              
              // Financial Cards
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Toplam Bakiye Card
                      _buildFinancialCard(
                        title: 'Toplam Bakiye',
                        value: '₺45,250',
                        valueColor: Colors.black,
                        icon: Icons.credit_card,
                        iconColor: Colors.blue,
                        backgroundColor: Colors.green.shade100,
                      ),
                      const SizedBox(height: 13),
                      
                      // Bu Ay Tasarruf Card
                      _buildFinancialCard(
                        title: 'Bu Ay Tasarruf',
                        value: '₺2,840',
                        valueColor: Colors.green,
                        subtitle: '+15% geçen aya göre',
                        subtitleColor: Colors.green[400],
                        icon: Icons.trending_up,
                        iconColor: Colors.blue,
                        backgroundColor: Colors.green.shade100,
                      ),
                      const SizedBox(height: 13),
                      
                      // Yatırım Portföyü Card
                      _buildFinancialCard(
                        title: 'Yatırım Portföyü',
                        value: '₺18,650',
                        valueColor: Colors.blue,
                        subtitle: '+0.5% getiri',
                        subtitleColor: Colors.blue[400],
                        icon: Icons.bar_chart,
                        iconColor: Colors.blue,
                        backgroundColor: Colors.green.shade100,
                      ),
                      const SizedBox(height: 13),
                      
                      // Hedef İlerleme Card
                      _buildFinancialCard(
                        title: 'Hedef İlerleme',
                        value: '%68',
                        valueColor: Colors.purple,
                        subtitle: 'Yıllık hedefin',
                        subtitleColor: Colors.purple[400],
                        icon: Icons.flag,
                        iconColor: Colors.blue,
                        backgroundColor: Colors.green.shade100,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFinancialCard({
    required String title,
    required String value,
    required Color valueColor,
    String? subtitle,
    Color? subtitleColor,
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12), // 20'den 12'ye düşürüldü
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 5,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14, // 16'dan 14'e düşürüldü
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6), // 8'den 6'ya düşürüldü
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 20, // 24'ten 20'ye düşürüldü
                    fontWeight: FontWeight.bold,
                    color: valueColor,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2), // 4'ten 2'ye düşürüldü
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12, // 14'ten 12'ye düşürüldü
                      color: subtitleColor ?? Colors.grey[500],
                    ),
                  ),
                ],
              ],
            ),
          ),
          Container(
            width: 40, // 50'den 40'a düşürüldü
            height: 40, // 50'den 40'a düşürüldü
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(20), // 25'ten 20'ye düşürüldü
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 20, // 24'ten 20'ye düşürüldü
            ),
          ),
        ],
      ),
    );
  }
}
