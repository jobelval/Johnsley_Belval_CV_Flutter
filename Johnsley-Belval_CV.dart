import 'package:flutter/material.dart';

void main() {
  runApp(const CVApp());
}

class CVApp extends StatelessWidget {
  const CVApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mon CV Professionnel',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: const CVScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CVScreen extends StatelessWidget {
  const CVScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'JOHNSLEY BELVAL - CV',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Header
            _buildHeaderSection(),
            const SizedBox(height: 24),
            
            // Section Expérience Professionnelle
            _buildSectionTitle('EXPÉRIENCE PROFESSIONNELLE'),
            const SizedBox(height: 12),
            _buildExperienceItem(
              'Stage en Développement Web',
              'BIJ Group (Build for, Invest in and Journey with)',
              'Port-au-Prince, Haïti',
              'Juillet 2025 - Septembre 2025',
              [
                'Conception et développement du site officiel sous WordPress',
                'Création du portfolio professionnel du Directeur',
                'Design responsive pour une meilleure expérience utilisateur',
                'Collaboration avec l\'équipe communication'
              ],
            ),
            const SizedBox(height: 16),
            _buildExperienceItem(
              'Stage en Gestion de Données',
              'Haitian Education and Leadership Program (HELP)',
              'Port-au-Prince, Haïti',
              'Novembre 2023 - Septembre 2024',
              [
                'Gestion de plus de 10,000 comptes partenaires',
                'Identification et correction d\'erreurs',
                'Création de rapports de synthèse',
                'Numérisation et archivage de documents'
              ],
            ),
            const SizedBox(height: 16),
            _buildVolunteerItem(),
            const SizedBox(height: 16),
            _buildTutorItem(),
            
            // Section Formation
            const SizedBox(height: 24),
            _buildSectionTitle('FORMATION'),
            const SizedBox(height: 12),
            _buildEducationItem(),
            
            // Section Certifications
            const SizedBox(height: 24),
            _buildSectionTitle('CERTIFICATIONS'),
            const SizedBox(height: 12),
            _buildCertificationsItem(),
            
            // Section Compétences
            const SizedBox(height: 24),
            _buildSectionTitle('COMPÉTENCES'),
            const SizedBox(height: 12),
            _buildSkillsSection(),
            
            // Section Langues
            const SizedBox(height: 24),
            _buildSectionTitle('LANGUES'),
            const SizedBox(height: 12),
            _buildLanguagesSection(),
            
            // Section Contact
            const SizedBox(height: 24),
            _buildSectionTitle('INFORMATIONS SUPPLÉMENTAIRES'),
            const SizedBox(height: 12),
            _buildContactSection(),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue[100]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Placeholder pour photo
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Icon(
                  Icons.person,
                  size: 40,
                  color: Colors.blue[700],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Johnsley Belval',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[900],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Étudiant en Informatique - 4ème année',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.school, size: 16, color: Colors.blue[700]),
                        const SizedBox(width: 6),
                        Text(
                          'ESIH - École Supérieure d\'Infotronique d\'Haïti',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      padding: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.blue[300]!,
            width: 2,
          ),
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.blue[900],
        ),
      ),
    );
  }

  Widget _buildExperienceItem(String title, String company, String location, String period, List<String> tasks) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  period,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.blue[800],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.business, size: 14, color: Colors.blue[700]),
              const SizedBox(width: 6),
              Text(
                company,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Icon(Icons.location_on, size: 14, color: Colors.blue[700]),
              const SizedBox(width: 6),
              Text(
                location,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...tasks.map((task) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 4, right: 8),
                  child: Icon(
                    Icons.circle,
                    size: 6,
                    color: Colors.blue[400],
                  ),
                ),
                Expanded(
                  child: Text(
                    task,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
          )).toList(),
        ],
      ),
    );
  }

  Widget _buildVolunteerItem() {
    return _buildExperienceItem(
      'Bénévole - Laboratoire Informatique',
      'Haitian Education and Leadership Program (HELP)',
      'Port-au-Prince, Haïti',
      'Janvier 2024 - Février 2024',
      [
        'Conception d\'affiches pour promouvoir formations et événements',
        'Développement de tutoriels pour étudiants',
        'Création d\'infographies pour règles d\'utilisation',
        'Organisation de réunions en ligne'
      ],
    );
  }

  Widget _buildTutorItem() {
    return _buildExperienceItem(
      'Tuteur d\'Anglais',
      'Haitian Education and Leadership Program (HELP)',
      'Port-au-Prince, Haïti',
      'Octobre 2023 - Décembre 2023',
      [
        'Création de présentations PowerPoint animées',
        'Développement de guides visuels',
        'Conception d\'affiches pour discussions en anglais',
        'Création de quiz interactifs sur Kahoot'
      ],
    );
  }

  Widget _buildEducationItem() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Licence en Informatique',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  'En cours - 4ème année',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.green[800],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.school, size: 14, color: Colors.blue[700]),
              const SizedBox(width: 6),
              Text(
                'ESIH - École Supérieure d\'Infotronique d\'Haïti',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Gestion des Petites et Moyennes Entreprises (2 ans)',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.card_membership, size: 14, color: Colors.blue[700]),
              const SizedBox(width: 6),
              Text(
                'Bourse d\'Excellence Compétitive HELP (2022-2026)',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '• Programme Leadership et Citoyenneté (4 ans)',
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
                Text(
                  '• Cours d\'informatique (2 ans)',
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
                Text(
                  '• Programme d\'anglais (4 ans)',
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCertificationsItem() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Certifications en Développement Web - D-CLIC / OIF (2025)',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          _buildSkillLevel('Débutant', 'HTML5, CSS3, JavaScript', Colors.blue[100]!, Colors.blue[800]!),
          const SizedBox(height: 6),
          _buildSkillLevel('Intermédiaire', 'CMS, HTML/CSS/JS avancé, PHP/MySQL', Colors.green[100]!, Colors.green[800]!),
          const SizedBox(height: 6),
          _buildSkillLevel('Avancé (en cours)', 'React, Laravel, Sécurité Web', Colors.orange[100]!, Colors.orange[800]!),
        ],
      ),
    );
  }

  Widget _buildSkillLevel(String level, String skills, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: textColor,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              level,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              skills,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[800],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsSection() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Compétences Techniques',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildSkillChip('Microsoft Office'),
              _buildSkillChip('Word'),
              _buildSkillChip('PowerPoint'),
              _buildSkillChip('Excel'),
              _buildSkillChip('C++'),
              _buildSkillChip('Java'),
              _buildSkillChip('SQL'),
              _buildSkillChip('Réseaux'),
              _buildSkillChip('Flutter'),
              _buildSkillChip('Dart'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String skill) {
    return Chip(
      label: Text(
        skill,
        style: TextStyle(fontSize: 12),
      ),
      backgroundColor: Colors.blue[50],
      side: BorderSide(color: Colors.blue[200]!),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }

  Widget _buildLanguagesSection() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Langues',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _buildLanguageItem('Créole Haïtien', 'Langue maternelle', 1.0),
          const SizedBox(height: 8),
          _buildLanguageItem('Français', 'Intermédiaire', 0.7),
          const SizedBox(height: 8),
          _buildLanguageItem('Anglais', 'Intermédiaire', 0.7),
        ],
      ),
    );
  }

  Widget _buildLanguageItem(String language, String level, double proficiency) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              language,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              level,
              style: TextStyle(
                fontSize: 13,
                color: Colors.blue[700],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        // Correction: Encapsuler LinearProgressIndicator dans ClipRRect pour les bords arrondis
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: proficiency,
            backgroundColor: Colors.grey[200],
            color: Colors.blue,
            minHeight: 6,
          ),
        ),
      ],
    );
  }

  Widget _buildContactSection() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Coordonnées',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          _buildContactInfo(Icons.location_on, 'Port-au-Prince, Haïti'),
          const SizedBox(height: 8),
          _buildContactInfo(Icons.email, 'Email: belvaljohnsley@gmail.com'),
          const SizedBox(height: 8),
          _buildContactInfo(Icons.phone, 'Téléphone: +509 36 57 1516'),
          const SizedBox(height: 8),
          _buildContactInfo(Icons.link, 'LinkedIn: '),
        ],
      ),
    );
  }

  Widget _buildContactInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.blue[700]),
        const SizedBox(width: 12),
        Text(
          text,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}