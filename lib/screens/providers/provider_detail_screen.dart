import 'package:flutter/material.dart';
import 'provider_form_screen.dart';

class ProviderDetailScreen extends StatelessWidget {
  final Map<String, dynamic> provider;

  const ProviderDetailScreen({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final fullName = '${provider['provider_name'] ?? ''} ${provider['provider_last_name'] ?? ''}'.trim();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Proveedor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProviderFormScreen(provider: provider),
                ),
              );
              if (result == true && context.mounted) {
                Navigator.pop(context, true);
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFFFF9800).withOpacity(0.8),
                    const Color(0xFFFF9800),
                  ],
                ),
              ),
              child: Center(
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  child: Text(
                    fullName.isNotEmpty ? fullName[0].toUpperCase() : 'P',
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF9800),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          fullName.isNotEmpty ? fullName : 'Sin nombre',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: provider['provider_state'] == 'Activo'
                              ? Colors.green[100]
                              : Colors.red[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          provider['provider_state'] ?? 'Inactivo',
                          style: TextStyle(
                            fontSize: 14,
                            color: provider['provider_state'] == 'Activo'
                                ? Colors.green[800]
                                : Colors.red[800],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  _InfoCard(
                    icon: Icons.badge_outlined,
                    title: 'ID del Proveedor',
                    value: provider['provider_id']?.toString() ?? 'N/A',
                  ),
                  const SizedBox(height: 16),
                  _InfoCard(
                    icon: Icons.person_outline,
                    title: 'Nombre',
                    value: provider['provider_name'] ?? 'Sin nombre',
                  ),
                  const SizedBox(height: 16),
                  _InfoCard(
                    icon: Icons.person_outline,
                    title: 'Apellido',
                    value: provider['provider_last_name'] ?? 'Sin apellido',
                  ),
                  const SizedBox(height: 16),
                  _InfoCard(
                    icon: Icons.email_outlined,
                    title: 'Correo Electrónico',
                    value: provider['provider_mail'] ?? 'Sin correo',
                  ),
                  const SizedBox(height: 16),
                  _InfoCard(
                    icon: Icons.info_outline,
                    title: 'Estado',
                    value: provider['provider_state'] ?? 'Inactivo',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFF9800).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: const Color(0xFFFF9800),
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}