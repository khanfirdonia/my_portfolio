
import '../models/student.dart';
import '../models/skill.dart';
import '../models/academic_step.dart';

const List<Student> students = [
  // Premier étudiant : Nour
  Student(
    id: '01',
    name: 'Nour Omrane',
    field: 'Étudiante en Informatique',
    bio: 'Étudiante en informatique passionnée par les nouvelles technologies, la gestion des systèmes d’information et le monde du digital. J’aime apprendre, travailler en équipe et découvrir de nouveaux défis.',
    email: 'nour.omrane@gmail.com',
    github: 'omranenour-art',
    linkedin: 'linkedin.com/in/nour-omrane',
    photo: 'assets/images/nour.png',

    academicSteps: [
      AcademicStep(
        period: '2024 – Aujourd’hui',
        title: 'Licence en Informatique',
        school: 'Institut International de Technologie (IIT) - Sfax',
        detail: 'Génie logiciel et systèmes d’information',
      ),
      AcademicStep(
        period: '2024',
        title: 'Baccalauréat Sciences expérimentales',
        school: 'Lycée en Tunisie',
      ),
    ],

    skills: [
      Skill(name: 'Java', level: 75, isTechnical: true),
      Skill(name: 'Flutter', level: 70, isTechnical: true),
      Skill(name: 'Dart', level: 65, isTechnical: true),
      Skill(name: 'HTML / CSS', level: 80, isTechnical: true),
      Skill(name: 'Travail d’équipe', level: 95, isTechnical: false),
      Skill(name: 'Communication', level: 90, isTechnical: false),
      Skill(name: 'Créativité', level: 90, isTechnical: false),
      Skill(name: 'Résolution de problèmes', level: 85, isTechnical: false),
    ],
  ),

  
  Student(
    id: '02',
    name: 'Donia khanfir',
    field: 'Étudiante en Informatique',
    bio: 'Étudiante motivée et curieuse, intéressée par le développement mobile, les technologies numériques et le travail collaboratif.',
    email: 'khanfirdonia80@gmail.com',
    github: 'khanfirdonia',
    linkedin: 'linkedin.com/in/khanfirdonia',
    photo: 'assets/images/donia.jpg',

    academicSteps: [
      AcademicStep(
        period: '2024 – Aujourd’hui',
        title: 'Licence en Informatique',
        school: 'Institut International de Technologie (IIT) - Sfax',
        detail: 'Génie logiciel et systèmes d’information',
      ),
      AcademicStep(
        period: '2024',
        title: 'Baccalauréat Sciences expérimentales',
        school: 'Lycée en Tunisie',
      ),
    ],

    skills: [
      Skill(name: 'Flutter', level: 80, isTechnical: true),
      Skill(name: 'Dart', level: 75, isTechnical: true),
      Skill(name: 'Firebase', level: 70, isTechnical: true),
      Skill(name: 'Travail d’équipe', level: 90, isTechnical: false),
      Skill(name: 'Communication', level: 85, isTechnical: false),
      Skill(name: 'Adaptabilité', level: 90, isTechnical: false),
    ],
  ),
];
