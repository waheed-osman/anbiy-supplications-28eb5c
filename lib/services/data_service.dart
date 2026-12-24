import '../models/prophet.dart';
import '../models/supplication.dart';

class DataService {
  static List<Prophet> getInitialProphets() {
    return [
      Prophet(
        id: 'adam',
        name: 'آدم عليه السلام',
        title: 'أبو البشر',
        brief: 'أول الأنبياء وأول من تاب فتاب الله عليه.',
        iconName: 'person',
      ),
      Prophet(
        id: 'ibrahim',
        name: 'إبراهيم عليه السلام',
        title: 'خليل الله',
        brief: 'إمام الحنفاء وباني الكعبة.',
        iconName: 'shield',
      ),
      Prophet(
        id: 'musa',
        name: 'موسى عليه السلام',
        title: 'كليم الله',
        brief: 'صاحب المعجزة الكبرى ومواجه فرعون.',
        iconName: 'auto_awesome',
      ),
      Prophet(
        id: 'yunus',
        name: 'يونس عليه السلام',
        title: 'ذو النون',
        brief: 'النبذي الذي نادى في الظلمات.',
        iconName: 'water',
      ),
      Prophet(
        id: 'ayyub',
        name: 'أيوب عليه السلام',
        title: 'صابر الأنبياء',
        brief: 'ضرب المثل الأعلى في الصبر على البلاء.',
        iconName: 'favorite',
      ),
      Prophet(
        id: 'zakariya',
        name: 'زكريا عليه السلام',
        title: 'كافل مريم',
        brief: 'الشيخ الصالح الذي رزقه الله بيحيى.',
        iconName: 'spa',
      ),
      Prophet(
        id: 'yusuf',
        name: 'يوسف عليه السلام',
        title: 'صديق الأمة',
        brief: 'عاش قصة صبر عجيبة بين الجب والملك.',
        iconName: 'star',
      ),
      Prophet(
        id: 'nuh',
        name: 'نوح عليه السلام',
        title: 'شيخ المرسلين',
        brief: 'دعا قومه ألف سنة إلا خمسين عاماً.',
        iconName: 'sailing',
      ),
      Prophet(
        id: 'shuayb',
        name: 'شعيب عليه السلام',
        title: 'خطيب الأنبياء',
        brief: 'دعا أهل مدين للإيمان وإيفاء الكيلم.',
        iconName: 'balance',
      ),
    ];
  }

  static List<Supplication> getInitialSupplications() {
    return [
      Supplication(
        id: 's1',
        prophetId: 'adam',
        prophetName: 'آدم عليه السلام',
        text: 'رَبَّنَا ظَلَمْنَا أَنفُسَنَا وَإِن لَّمْ تَغْفِرْ لَنَا وَتَرْحَمْنَا لَنَكُونَنَّ مِنَ الْخَاسِرِينَ',
        source: 'سورة الأعراف - الآية 23',
        explanation: 'دعاء الاعتراف بالذنب والتوبة النصوحة وطلب المغفرة والرحمة.',
      ),
      Supplication(
        id: 's2',
        prophetId: 'ibrahim',
        prophetName: 'إبراهيم عليه السلام',
        text: 'رَبِّ اجْعَلْنِي مُقِيمَ الصَّلاةِ وَمِن ذُرِّيَّتِي رَبَّنَا وَتَقَبَّلْ دُعَاءِ',
        source: 'سورة إبراهيم - الآية 40',
        explanation: 'دعاء بالحفاظ على إقامة الصلاة والذرية الصالحة.',
      ),
      Supplication(
        id: 's3',
        prophetId: 'ibrahim',
        prophetName: 'إبراهيم عليه السلام',
        text: 'رَبَّنَا تَقَبَّل منا إِنَّكَ أَنتَ السَّمِيعُ الْعَلِيمُ',
        source: 'سورة البقرة - الآية 127',
        explanation: 'دعاء عند رفع قواعد البيت الحرام بقبول الأعمال.',
      ),
      Supplication(
        id: 's4',
        prophetId: 'musa',
        prophetName: 'موسى عليه السلام',
        text: 'رَبِّ اشْرَحْ لِي صَدْرِي * وَيَسِّرْ لِي أَمْرِي * وَاحْلُلْ عُقْدَةً مِّن لِّسَانِي * يَفْقَهُوا قَوْلِي',
        source: 'سورة طه - الآيات 25-28',
        explanation: 'دعاء لطلب التيسير والشرح وانطلاق اللسان بالحق.',
      ),
      Supplication(
        id: 's5',
        prophetId: 'musa',
        prophetName: 'موسى عليه السلام',
        text: 'رَبِّ إِنِّي ظَلَمْتُ نَفْسِي فَاغْفِرْ لِي',
        source: 'سورة القصص - الآية 16',
        explanation: 'استغفار وطلب الرحمة عند الشدائد.',
      ),
      Supplication(
        id: 's6',
        prophetId: 'yunus',
        prophetName: 'يونس عليه السلام',
        text: 'لَّا إِلَهَ إِلَّا أَنتَ سُبْحَانَكَ إِنِّي كُنتُ مِنَ الظَّالِمِينَ',
        source: 'سورة الأنبياء - الآية 87',
        explanation: 'دعاء ذي النون في بطن الحوت، وهو عظيم في كشف الكرب.',
      ),
      Supplication(
        id: 's7',
        prophetId: 'ayyub',
        prophetName: 'أيوب عليه السلام',
        text: 'أَنِّي مَسَّنِيَ الضُّرُّ وَأَنتَ أَرْحَمُ الرَّاحِمِينَ',
        source: 'سورة الأنبياء - الآية 83',
        explanation: 'دعاء الصبر عند المرض والبلاء لرفع الضر.',
      ),
      Supplication(
        id: 's8',
        prophetId: 'zakariya',
        prophetName: 'زكريا عليه السلام',
        text: 'رَبِّ لَا تَذَرْنِي فَرْدًا وَأَنتَ خَيْرُ الْوَارِثِينَ',
        source: 'سورة الأنبياء - الآية 89',
        explanation: 'دعاء طلب الذرية الصالحة واليقين في إجابة الله.',
      ),
      Supplication(
        id: 's9',
        prophetId: 'zakariya',
        prophetName: 'زكريا عليه السلام',
        text: 'رَبِّ هَبْ لِي مِن لَّدُنْكَ ذُرِّيَّةً طَيِّبَةً إِنَّكَ سَمِيعُ الدُّعَاءِ',
        source: 'سورة آل عمران - الآية 38',
        explanation: 'دعاء خاشع لطلب الولد الصالح المبارك.',
      ),
      Supplication(
        id: 's10',
        prophetId: 'yusuf',
        prophetName: 'يوسف عليه السلام',
        text: 'فَاطِرَ السَّمَاوَاتِ وَالأَرْضِ أَنتَ وَلِيِّي فِي الدُّنُوَ والآخِرَةِ تَوَفَّنِي مُسْلِماً وَأَلْحِقْنِي بِالصَّالِحِينَ',
        source: 'سورة يوسف - الآية 101',
        explanation: 'دعاء الثبات على الإسلام وحسن الخاتمة.',
      ),
      Supplication(
        id: 's11',
        prophetId: 'nuh',
        prophetName: 'نوح عليه السلام',
        text: 'رَبِّ أَعُوذُ بِكَ أَنْ أَسْأَلَكَ مَا لَيْسَ لِي بِهِ عِلْمٌ وَإِلَّا تَغْفِرْ لِي وَتَرْحَمْنِي أَكُن مِّنَ الْخَاسِرِينَ',
        source: 'سورة هود - الآية 47',
        explanation: 'دعاء التورع عن الخوض فيما لا يعلم الاستغفار من الزلل.',
      ),
      Supplication(
        id: 's12',
        prophetId: 'shuayb',
        prophetName: 'شعيب عليه السلام',
        text: 'عَلَى اللَّهِ تَوَكَّلْنَا رَبَّنَا افْتَحْ بَيْنَتَنَا وَبَيْنَ قَوْمِنَا بِالْحَقِّ وَأَنتَ خَيْرُ الْفَاتِحِينَ',
        source: 'سورة الأعراف - الآية 89',
        explanation: 'دعاء التوكل وطلب الحكم العدل بين الحق والباطل.',
      ),
    ];
  }
}
