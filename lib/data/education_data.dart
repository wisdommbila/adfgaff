import 'package:twogeda/APIServices/api_config.dart';
import 'package:twogeda/models/education/exam_model.dart';

final List<Exam> popularExams = [
  Exam(
    name: "JAMB",
    description: "Joint Admission and matriculations board",
    image:
        "https://2.bp.blogspot.com/-e8Wp3g8JVd4/Wqd_wNMb9QI/AAAAAAAAAHc/bPDJ2kzin_E1iCKq8-NDwBCcRKKUXTlkwCLcBGAs/s1600/jamb-logo.png",
    url: "https://www.jamb.gov.ng",
  ),
  Exam(
    name: "WAEC",
    description: "West African Examinations Council",
    image:
        "https://edugist.org/wp-content/uploads/2019/06/WAEC-logo-300x166.jpg",
    url: "https://www.waecnigeria.org/",
  ),
  Exam(
    name: "NECO",
    description: "National Examinations Council",
    image: "https://neco.gov.ng/assets/neco-logo.df6f9256.png",
    url: "https://neco.gov.ng/",
  ),
];

final List<Exam> otherExaminations = [
  Exam(
    name: "NDA",
    description: "Nationa Defense Academy",
    image:
        "https://dailytrust.com/wp-content/uploads/2021/08/The-Nigerian-Defence-Academy-NDA-2.jpg",
    url: "https://nda.edu.ng/",
  ),
  Exam(
    name: "NABTEB",
    description: "National Business and Technical Examinations Board",
    image: "https://nabteb.gov.ng/wp-content/uploads/2021/09/logo.png",
    url: "https://nabteb.gov.ng/",
  ),
  Exam(
    name: "NIMASA",
    description: "Nagerian meritime Administration and safety Agency",
    image: "https://edutorial.ng/wp-content/uploads/2017/04/WAEC-LOGO.jpg",
    url: "https://nimasa.gov.ng/",
  ),
  Exam(
    name: "TRCN PQE",
    description:
        "Teacher's registration council of nigeria Professiona Qualifying examination",
    image: "https://neco.gov.ng/assets/neco-logo.df6f9256.png",
    url: "https://trcn.gov.ng/",
  ),
];
