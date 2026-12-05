import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: VillageSetuPanchangApp()));

class VillageSetuPanchangApp extends StatefulWidget {
  const VillageSetuPanchangApp({super.key});
  @override
  State<VillageSetuPanchangApp> createState() => _VillageSetuPanchangAppState();
}

class _VillageSetuPanchangAppState extends State<VillageSetuPanchangApp> {
  int tab = 0;
  String search = '', leaderSearch = '', filterBlood = 'सभी', leaderFilter = 'सभी';
  int newsIdx = 0;
  Timer? _timer;

  final Map<String, List<String>> stateVillages = {
    'राजस्थान': ['सांचौर', 'रानीवाड़ा', 'भीनमाल', 'जालोर', 'बाड़मेर', 'सिरोही', 'जोधपुर', 'पाली', 'नागौर', 'बीकानेर', 'जयपुर', 'कोटा'],
    'गुजरात': ['सूरत', 'अहमदाबाद', 'डीसा', 'पालनपुर', 'मेहसाणा', 'राजकोट'],
    'महाराष्ट्र': ['मुंबई', 'पुणे', 'ठाणे', 'नासिक'],
  };

  final List<Map<String, String>> members = [
    {'name': 'रमेशभाई चौधरी', 'state': 'राजस्थान', 'village': 'सांचौर', 'city': 'सूरत', 'biz': 'कृषि व टेक्सटाइल', 'blood': 'B+', 'phone': '9876543211'},
    {'name': 'सुरेशभाई पटेल', 'state': 'राजस्थान', 'village': 'रानीवाड़ा', 'city': 'अहमदाबाद', 'biz': 'डेयरी व खेती', 'blood': 'A+', 'phone': '9876543212'},
    {'name': 'महेशभाई पटेल', 'state': 'गुजरात', 'village': 'डीसा', 'city': 'सूरत', 'biz': 'व्यापार', 'blood': 'O+', 'phone': '9876543213'},
  ];

  final List<Map<String, String>> leadersSaints = [
    {'cat': 'संत-महात्मा', 'name': 'बाबा रामदेव जी महाराज', 'post': 'लोकदेवता • रुणिचा धाम', 'area': 'जैसलमेर / संपूर्ण भारत'},
    {'cat': 'संत-महात्मा', 'name': 'संत श्री राजाराम जी महाराज', 'post': 'गुरु महाराज • शिकारपुरा धाम', 'area': 'जोधपुर / राजस्थान'},
    {'cat': 'संत-महात्मा', 'name': 'संत श्री खेतेश्वर जी महाराज', 'post': 'संस्थापक • ब्रह्मधाम आसोतरा', 'area': 'बालोतरा / बाड़मेर'},
    {'cat': 'भारत के नेता', 'name': 'श्री नरेंद्र मोदी जी', 'post': 'माननीय प्रधानमंत्री (भारत)', 'area': 'वाराणसी लोकसभा'},
    {'cat': 'भारत के नेता', 'name': 'श्री अमित शाह जी', 'post': 'केंद्रीय गृह एवं सहकारिता मंत्री', 'area': 'गांधीनगर लोकसभा'},
    {'cat': 'भारत के नेता', 'name': 'श्री राजनाथ सिंह जी', 'post': 'केंद्रीय रक्षा मंत्री', 'area': 'लखनऊ लोकसभा'},
    {'cat': 'भारत के नेता', 'name': 'श्री नितिन गडकरी जी', 'post': 'केंद्रीय सड़क परिवहन मंत्री', 'area': 'नागपुर लोकसभा'},
    {'cat': 'भारत के नेता', 'name': 'श्री शिवराज सिंह चौहान जी', 'post': 'केंद्रीय कृषि मंत्री', 'area': 'विदिशा लोकसभा'},
    {'cat': 'गुजरात नेता', 'name': 'श्री शंकरभाई चौधरी', 'post': 'अध्यक्ष - गुजरात विधानसभा व बनास डेयरी', 'area': 'थराद / बनासकांठा'},
    {'cat': 'गुजरात नेता', 'name': 'श्री भूपेंद्रभाई पटेल', 'post': 'माननीय मुख्यमंत्री (गुजरात)', 'area': 'अहमदाबाद'},
    {'cat': 'गुजरात नेता', 'name': 'श्रीमती गेनीबेन ठाकोर', 'post': 'लोकसभा सांसद', 'area': 'बनासकांठा (गुजरात)'},
    {'cat': 'राजस्थान विधायक', 'name': 'श्री भजनलाल शर्मा', 'post': 'माननीय मुख्यमंत्री (राजस्थान)', 'area': 'सांगानेर (जयपुर)'},
    {'cat': 'राजस्थान विधायक', 'name': 'श्रीमती दीया कुमारी', 'post': 'माननीय उपमुख्यमंत्री', 'area': 'विद्याधर नगर (जयपुर)'},
    {'cat': 'राजस्थान विधायक', 'name': 'डॉ. प्रेमचंद बैरवा', 'post': 'माननीय उपमुख्यमंत्री', 'area': 'दूदू (जयपुर)'},
    {'cat': 'राजस्थान विधायक', 'name': 'श्री जीवाराम जी चौधरी', 'post': 'माननीय विधायक', 'area': 'सांचौर विधानसभा'},
    {'cat': 'राजस्थान विधायक', 'name': 'श्री रतन जी देवासी', 'post': 'माननीय विधायक', 'area': 'रानीवाड़ा विधानसभा'},
    {'cat': 'राजस्थान विधायक', 'name': 'श्री जोगेश्वर जी गर्ग', 'post': 'मुख्य सचेतक व विधायक', 'area': 'जालोर विधानसभा'},
    {'cat': 'राजस्थान विधायक', 'name': 'श्री ओटाराम जी देवासी', 'post': 'राज्य मंत्री एवं विधायक', 'area': 'सिरोही विधानसभा'},
    {'cat': 'राजस्थान विधायक', 'name': 'श्री अशोक गहलोत', 'post': 'पूर्व मुख्यमंत्री एवं विधायक', 'area': 'सरदारपुरा (जोधपुर)'},
    {'cat': 'राजस्थान विधायक', 'name': 'श्रीमती वसुंधरा राजे', 'post': 'पूर्व मुख्यमंत्री एवं विधायक', 'area': 'झालरापाटन (झालावाड़)'},
    {'cat': 'राजस्थान विधायक', 'name': 'श्री सचिन पायलट', 'post': 'पूर्व उपमुख्यमंत्री एवं विधायक', 'area': 'टोंक विधानसभा'},
    {'cat': 'राजस्थान विधायक', 'name': 'श्री रविंद्र सिंह भाटी', 'post': 'माननीय विधायक', 'area': 'शिव (बाड़मेर)'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री ओम बिरला', 'post': 'लोकसभा अध्यक्ष एवं सांसद', 'area': 'कोटा लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री गजेंद्र सिंह शेखावत', 'post': 'केंद्रीय मंत्री एवं सांसद', 'area': 'जोधपुर लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री अर्जुन राम मेघवाल', 'post': 'केंद्रीय कानून मंत्री एवं सांसद', 'area': 'बीकानेर लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री भूपेंद्र यादव', 'post': 'केंद्रीय पर्यावरण मंत्री एवं सांसद', 'area': 'अलवर लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री भागीरथ चौधरी', 'post': 'केंद्रीय कृषि राज्य मंत्री एवं सांसद', 'area': 'अजमेर लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री लुम्बाराम जी चौधरी', 'post': 'लोकसभा सांसद', 'area': 'जालोर-सिरोही लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री पी. पी. चौधरी', 'post': 'लोकसभा सांसद', 'area': 'पाली लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री उम्मेदाराम बेनीवाल', 'post': 'लोकसभा सांसद', 'area': 'बाड़मेर-जैसलमेर लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री हनुमान बेनीवाल', 'post': 'लोकसभा सांसद', 'area': 'नागौर लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्रीमती मंजू शर्मा', 'post': 'लोकसभा सांसद', 'area': 'जयपुर शहर लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री मन्नालाल रावत', 'post': 'लोकसभा सांसद', 'area': 'उदयपुर लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री सी. पी. जोशी', 'post': 'लोकसभा सांसद', 'area': 'चित्तौड़गढ़ लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री दुष्यंत सिंह', 'post': 'लोकसभा सांसद', 'area': 'झालावाड़-बारां लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री राजकुमार रोत', 'post': 'लोकसभा सांसद', 'area': 'बांसवाड़ा-डूंगरपुर लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री अमराराम', 'post': 'लोकसभा सांसद', 'area': 'सीकर लोकसभा'},
    {'cat': 'राजस्थान सांसद', 'name': 'श्री राहुल कस्वां', 'post': 'लोकसभा सांसद', 'area': 'चूरू लोकसभा'},
  ];

  final List<Map<String, String>> dailyNews = [
    {'tag': 'किसान योजना', 'date': '5 दिसंबर 2026', 'title': 'पीएम किसान सम्मान निधि की अगली किस्त और ई-केवाईसी अपडेट जारी', 'full': 'कृषि विभाग की ताज़ा सूचना के अनुसार, सभी पंजीकृत किसानों को अपनी भूमि सत्यापन और बैंक खाते की ई-केवाईसी प्रक्रिया पूरी करने की सलाह दी गई है। इसके माध्यम से पात्र किसान परिवारों के खाते में सीधे आर्थिक सहायता राशि भेजी जाएगी।'},
    {'tag': 'मानसून व मौसम', 'date': '5 दिसंबर 2026', 'title': 'राजस्थान व गुजरात में सुबह की ठंड बढ़ी, रबी फसलों के लिए मौसम अनुकूल', 'full': 'मौसम विभाग के ताज़ा पूर्वानुमान के मुताबिक राजस्थान और गुजरात के ग्रामीण इलाकों में अगले 4 दिनों तक आसमान साफ रहेगा। सुबह के समय हल्की ओस गिरने से गेहूँ, जीरा और सरसों की फसलों को प्राकृतिक नमी मिलेगी।'},
    {'tag': 'मंडी बाज़ार', 'date': '5 दिसंबर 2026', 'title': 'जोधपुर, मेड़ता और ऊँझा मंडी में जीरा व कपास के भावों में तेज़ी', 'full': 'निर्यात मांग बढ़ने के कारण आज प्रमुख कृषि उपज मंडियों में अच्छी गुणवत्ता वाले जीरे के भाव ₹24,500 प्रति क्विंटल तक पहुँचे। वहीं कपास ₹7,450 और मूंगफली ₹6,150 प्रति क्विंटल पर स्थिर बनी हुई है।'},
  ];

  final nCtrl = TextEditingController(), cCtrl = TextEditingController(), bCtrl = TextEditingController(), pCtrl = TextEditingController();
  String selState = 'राजस्थान', selVillage = 'सांचौर', selBlood = 'O+';

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (mounted) setState(() => newsIdx = (newsIdx + 1) % dailyNews.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredMembers = members.where((m) {
      final q = search.toLowerCase();
      return (m['name']!.toLowerCase().contains(q) || m['village']!.toLowerCase().contains(q) || m['state']!.toLowerCase().contains(q)) && (filterBlood == 'सभी' || m['blood'] == filterBlood);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F0),
      body: tab == 0 ? _homeTab() : tab == 1 ? _leadersTab() : tab == 2 ? _membersTab(filteredMembers) : _registerTab(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        indicatorColor: const Color(0xFFFFE0B2),
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.wb_sunny_outlined), selectedIcon: Icon(Icons.wb_sunny, color: Color(0xFFE65100)), label: 'होम'),
          NavigationDestination(icon: Icon(Icons.account_balance_outlined), selectedIcon: Icon(Icons.account_balance, color: Color(0xFFE65100)), label: 'नेता व संत'),
          NavigationDestination(icon: Icon(Icons.groups_outlined), selectedIcon: Icon(Icons.groups, color: Color(0xFFE65100)), label: 'विलेज लिस्ट'),
          NavigationDestination(icon: Icon(Icons.person_add_outlined), selectedIcon: Icon(Icons.person_add, color: Color(0xFFE65100)), label: 'नाम जोड़ें'),
        ],
      ),
    );
  }

  Widget _homeTab() {
    final news = dailyNews[newsIdx];
    return ListView(padding: EdgeInsets.zero, children: [
      Stack(clipBehavior: Clip.none, children: [
        Container(
          height: 220,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFFD84315), Color(0xFFFF8F00), Color(0xFFFFF59D)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          ),
          child: CustomPaint(painter: _MorningFarmPainter()),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(20)), child: const Text('🌅 सुप्रभात • 5 दिसंबर 2026 (शनिवार)', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))),
                const CircleAvatar(backgroundColor: Colors.white24, child: Icon(Icons.agriculture, color: Colors.white)),
              ]),
              const SizedBox(height: 8),
              const Text('विलेज सेतु', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
              const Text('पंचांग, किसान, संत, नेता व हर गाँव का संगम', style: TextStyle(color: Colors.white, fontSize: 12)),
            ]),
          ),
        ),
        Positioned(
          left: 14, right: 14, bottom: -26,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))]),
            child: const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Row(children: [
                Icon(Icons.wb_sunny, color: Colors.orange, size: 30),
                SizedBox(width: 10),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('मानसून व मौसम • 23°C', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  Text('साफ आसमान • खेती के लिए उत्तम', style: TextStyle(color: Colors.grey, fontSize: 11)),
                ]),
              ]),
              Chip(label: Text('लाइव', style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.bold)), backgroundColor: Color(0xFFE8F5E9), side: BorderSide.none),
            ]),
          ),
        ),
      ]),
      const SizedBox(height: 36),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          InkWell(
            onTap: _openFullPanchang,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF4A148C), Color(0xFF7B1FA2)]),
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))],
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('🕉️ आज का हिंदू व अंग्रेजी पंचांग', style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                  Text('पूरा पंचांग ➔', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                ]),
                const SizedBox(height: 8),
                Row(children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(10)),
                      child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('हिंदू पंचांग (संवत 2083)', style: TextStyle(color: Colors.amberAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                        SizedBox(height: 2),
                        Text('मार्गशीर्ष कृष्ण एकादशी', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                        Text('नक्षत्र: चित्रा • उत्पन्ना एकादशी', style: TextStyle(color: Colors.white70, fontSize: 10)),
                      ]),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(10)),
                      child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('English Calendar', style: TextStyle(color: Colors.lightBlueAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                        SizedBox(height: 2),
                        Text('05 December 2026', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                        Text('Saturday • Winter Season', style: TextStyle(color: Colors.white70, fontSize: 10)),
                      ]),
                    ),
                  ),
                ]),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () => _openNews(news),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.amber.shade400)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('🔴 ${news['tag']} • ${news['date']}', style: const TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold, fontSize: 11)),
                  const Text('पूरी खबर पढ़ें ➔', style: TextStyle(color: Colors.blue, fontSize: 11, fontWeight: FontWeight.bold)),
                ]),
                const SizedBox(height: 6),
                Text(news['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () => setState(() => tab = 1),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFBF360C), Color(0xFFE65100)]), borderRadius: BorderRadius.circular(16)),
              child: const Row(children: [
                CircleAvatar(backgroundColor: Colors.white24, child: Icon(Icons.account_balance, color: Colors.white)),
                SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('🇮🇳 भारत व राजस्थान के सभी नेता, सांसद व संत', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                  Text('PM मोदी, शंकरभाई चौधरी, जीवाराम जी, MP, MLA व संत', style: TextStyle(color: Colors.white70, fontSize: 11)),
                ])),
                Icon(Icons.arrow_forward_ios, color: Colors.white, size: 15),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('🩸 आपातकालीन रक्तदान (ब्लड ग्रुप चुनें)', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(spacing: 8, children: ['A+', 'B+', 'O+', 'AB+', 'A-', 'B-', 'O-'].map((bg) => ActionChip(
                label: Text(bg, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                backgroundColor: Colors.red.shade50,
                side: BorderSide.none,
                onPressed: () => setState(() { filterBlood = bg; tab = 2; }),
              )).toList()),
            ]),
          ),
          const SizedBox(height: 14),
          const Text('✨ ग्रामीण विशेष सेवाएं व नए विकल्प', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          GridView.count(
            shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, childAspectRatio: 2.3, crossAxisSpacing: 10, mainAxisSpacing: 10,
            children: [
              _cardBtn('मंडी भाव', 'जीरा, कपास, गेहूँ', Icons.storefront, Colors.green, () => _sheet('🌾 आज के ताज़ा मंडी भाव', ['जीरा: ₹24,500 / क्विंटल', 'कपास: ₹7,450 / क्विंटल', 'गेहूँ: ₹2,680 / क्विंटल'])),
              _cardBtn('किसान योजनाएं', 'PM-Kisan व बीमा', Icons.policy, Colors.indigo, () => _sheet('🏛️ सरकारी किसान योजनाएं', ['PM-किसान: ₹6,000 वार्षिक सहायता', 'फसल बीमा: प्राकृतिक आपदा सुरक्षा', 'KCC: कम ब्याज कृषि ऋण'])),
              _cardBtn('ग्रामीण ई-बाज़ार', 'ट्रैक्टर व पशु मंडी', Icons.shopping_bag, Colors.teal, () => _sheet('🚜 ग्रामीण ई-बाज़ार', ['महिंद्रा 575 ट्रैक्टर • ₹4,80,000', 'गिर नस्ल दुधारू गाय • ₹65,000'])),
              _cardBtn('आपात हेल्पलाइन', '108 व किसान कॉल', Icons.emergency, Colors.red, () => _sheet('🚨 आपातकालीन हेल्पलाइन', ['किसान कॉल सेंटर: 1800-180-1551', 'एम्बुलेंस सेवा: 108', 'पुलिस सहायता: 112'])),
            ],
          ),
          const SizedBox(height: 20),
        ]),
      ),
    ]);
  }

  void _openFullPanchang() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(
      appBar: AppBar(title: const Text('दैनिक हिंदू व अंग्रेजी पंचांग'), backgroundColor: const Color(0xFF4A148C), foregroundColor: Colors.white),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Card(
          color: Colors.purple.shade50,
          child: const ListTile(
            leading: Icon(Icons.calendar_month, color: Color(0xFF4A148C), size: 36),
            title: Text('English Panchang / Calendar', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4A148C))),
            subtitle: Text('Date: 05 December 2026\nDay: Saturday | Month: December | Year: 2026'),
            isThreeLine: true,
          ),
        ),
        const SizedBox(height: 10),
        const Text('🕉️ आज का संपूर्ण हिंदू पंचांग', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4A148C))),
        const SizedBox(height: 8),
        const Card(child: Column(children: [
          ListTile(leading: Icon(Icons.brightness_high, color: Colors.orange), title: Text('विक्रम संवत व शक संवत'), subtitle: Text('विक्रम संवत 2083 (पिंगल) • शक संवत 1948')),
          ListTile(leading: Icon(Icons.nightlight_round, color: Colors.indigo), title: Text('मास, पक्ष व तिथि'), subtitle: Text('मार्गशीर्ष मास • कृष्ण पक्ष • एकादशी तिथि (उत्पन्ना एकादशी)')),
          ListTile(leading: Icon(Icons.auto_awesome, color: Colors.deepOrange), title: Text('नक्षत्र व योग'), subtitle: Text('चित्रा नक्षत्र • सौभाग्य योग')),
          ListTile(leading: Icon(Icons.wb_twilight, color: Colors.amber), title: Text('सूर्योदय व सूर्यास्त'), subtitle: Text('सूर्योदय: प्रातः 07:04 बजे • सूर्यास्त: सायं 05:52 बजे')),
          ListTile(leading: Icon(Icons.verified, color: Colors.green), title: Text('अभिजित मुहूर्त (शुभ समय)'), subtitle: Text('दोपहर 11:51 से 12:34 बजे तक (नए कार्य हेतु उत्तम)')),
          ListTile(leading: Icon(Icons.warning_amber, color: Colors.red), title: Text('राहुकाल (अशुभ समय)'), subtitle: Text('प्रातः 09:46 से 11:07 बजे तक (शुभ कार्य वर्जित)')),
        ])),
      ]),
    )));
  }

  Widget _cardBtn(String title, String sub, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
        child: Row(children: [
          CircleAvatar(backgroundColor: color.withValues(alpha: 0.12), child: Icon(icon, color: color, size: 22)),
          const SizedBox(width: 10),
          Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            Text(sub, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          ])),
        ]),
      ),
    );
  }

  void _sheet(String title, List<String> items) {
    showModalBottomSheet(context: context, builder: (_) => Padding(
      padding: const EdgeInsets.all(16),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
        const Divider(),
        ...items.map((e) => ListTile(leading: const Icon(Icons.check_circle, color: Colors.green), title: Text(e))),
      ]),
    ));
  }

  void _openNews(Map<String, String> currentNews) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(
      appBar: AppBar(title: const Text('विस्तृत समाचार'), backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Chip(label: Text('${currentNews['tag']} • ${currentNews['date']}', style: const TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold)), backgroundColor: Colors.orange.shade50),
        const SizedBox(height: 10),
        Text(currentNews['title']!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const Divider(height: 24),
        Text(currentNews['full']!, style: const TextStyle(fontSize: 16, height: 1.6)),
      ]),
    )));
  }

  Widget _leadersTab() {
    final list = leadersSaints.where((e) {
      final matchCat = leaderFilter == 'सभी' || e['cat'] == leaderFilter;
      final q = leaderSearch.toLowerCase();
      return matchCat && (e['name']!.toLowerCase().contains(q) || e['area']!.toLowerCase().contains(q) || e['post']!.toLowerCase().contains(q));
    }).toList();

    return Column(children: [
      AppBar(title: const Text('भारत व राजस्थान के नेता और संत'), backgroundColor: const Color(0xFFBF360C), foregroundColor: Colors.white),
      Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
        child: TextField(
          onChanged: (v) => setState(() => leaderSearch = v),
          decoration: InputDecoration(hintText: 'नेता, सांसद, विधायक, क्षेत्र या संत खोजें...', prefixIcon: const Icon(Icons.search), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)),
        ),
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(children: ['सभी', 'भारत के नेता', 'गुजरात नेता', 'राजस्थान विधायक', 'राजस्थान सांसद', 'संत-महात्मा'].map((cat) => Padding(
          padding: const EdgeInsets.only(right: 6),
          child: ChoiceChip(label: Text(cat, style: const TextStyle(fontSize: 12)), selected: leaderFilter == cat, selectedColor: Colors.orange.shade200, onSelected: (_) => setState(() => leaderFilter = cat)),
        )).toList()),
      ),
      Expanded(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          itemCount: list.length,
          itemBuilder: (_, i) {
            final item = list[i];
            final isSaint = item['cat'] == 'संत-महात्मा';
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              child: ListTile(
                leading: CircleAvatar(backgroundColor: isSaint ? Colors.orange.shade100 : Colors.blue.shade100, child: Icon(isSaint ? Icons.temple_hindu : Icons.account_balance, color: isSaint ? Colors.deepOrange : Colors.blue)),
                title: Text(item['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${item['post']}\n📍 क्षेत्र: ${item['area']}'),
                isThreeLine: true,
              ),
            );
          },
        ),
      ),
    ]);
  }

  Widget _membersTab(List<Map<String, String>> list) {
    return Column(children: [
      AppBar(title: const Text('विलेज व रक्तदाता सूची'), backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white),
      Padding(padding: const EdgeInsets.all(10), child: Row(children: [
        Expanded(flex: 2, child: TextField(onChanged: (v) => setState(() => search = v), decoration: const InputDecoration(hintText: 'नाम या गाँव खोजें...', prefixIcon: Icon(Icons.search), filled: true, fillColor: Colors.white))),
        const SizedBox(width: 8),
        Expanded(child: DropdownButtonFormField<String>(initialValue: filterBlood, decoration: const InputDecoration(filled: true, fillColor: Colors.white), items: ['सभी', 'A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'].map((b) => DropdownMenuItem<String>(value: b, child: Text(b))).toList(), onChanged: (v) => setState(() => filterBlood = v!))),
      ])),
      Expanded(child: ListView.builder(
        itemCount: list.length,
        itemBuilder: (_, i) => Card(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          child: ListTile(
            leading: CircleAvatar(backgroundColor: Colors.red, child: Text(list[i]['blood']!, style: const TextStyle(color: Colors.white))),
            title: Text(list[i]['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('📍 ${list[i]['village']} (${list[i]['state']}) | ${list[i]['city']}\n💼 ${list[i]['biz']} | 📞 ${list[i]['phone']}'),
            isThreeLine: true,
          ),
        ),
      )),
    ]);
  }

  Widget _registerTab() {
    final villages = stateVillages[selState]!;
    if (!villages.contains(selVillage)) selVillage = villages.first;
    return Column(children: [
      AppBar(title: const Text('नया सदस्य जोड़ें'), backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white),
      Expanded(child: ListView(padding: const EdgeInsets.all(16), children: [
        TextField(controller: nCtrl, decoration: const InputDecoration(labelText: 'पूरा नाम', filled: true, fillColor: Colors.white)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(initialValue: selState, decoration: const InputDecoration(labelText: 'राज्य चुनें (ऑटो लिस्ट)', filled: true, fillColor: Colors.white), items: stateVillages.keys.map((s) => DropdownMenuItem<String>(value: s, child: Text(s))).toList(), onChanged: (v) => setState(() { selState = v!; selVillage = stateVillages[selState]!.first; })),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(initialValue: selVillage, decoration: const InputDecoration(labelText: 'मूल विलेज (ऑटो लिस्ट)', filled: true, fillColor: Colors.white), items: villages.map((v) => DropdownMenuItem<String>(value: v, child: Text(v))).toList(), onChanged: (v) => setState(() => selVillage = v!)),
        const SizedBox(height: 8),
        TextField(controller: cCtrl, decoration: const InputDecoration(labelText: 'वर्तमान शहर', filled: true, fillColor: Colors.white)),
        const SizedBox(height: 8),
        TextField(controller: bCtrl, decoration: const InputDecoration(labelText: 'व्यवसाय / खेती', filled: true, fillColor: Colors.white)),
        const SizedBox(height: 8),
        TextField(controller: pCtrl, decoration: const InputDecoration(labelText: 'मोबाइल नंबर', filled: true, fillColor: Colors.white)),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(initialValue: selBlood, decoration: const InputDecoration(labelText: 'ब्लड ग्रुप', filled: true, fillColor: Colors.white), items: ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'].map((b) => DropdownMenuItem<String>(value: b, child: Text(b))).toList(), onChanged: (v) => setState(() => selBlood = v!)),
        const SizedBox(height: 16),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 46)),
          onPressed: () {
            if (nCtrl.text.isNotEmpty) {
              setState(() {
                members.add({'name': nCtrl.text, 'state': selState, 'village': selVillage, 'city': cCtrl.text, 'biz': bCtrl.text, 'blood': selBlood, 'phone': pCtrl.text});
                nCtrl.clear(); cCtrl.clear(); bCtrl.clear(); pCtrl.clear();
                tab = 2;
              });
            }
          },
          child: const Text('लिस्ट में नाम जोड़ें'),
        ),
      ])),
    ]);
  }
}

class _MorningFarmPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(Offset(size.width * 0.80, size.height * 0.42), 50, Paint()..color = const Color(0xFFFFF9C4).withValues(alpha: 0.35));
    canvas.drawCircle(Offset(size.width * 0.80, size.height * 0.42), 32, Paint()..color = const Color(0xFFFFF59D).withValues(alpha: 0.9));
    final bird = Paint()..color = const Color(0xFF4E342E).withValues(alpha: 0.6)..strokeWidth = 1.8..style = PaintingStyle.stroke;
    canvas.drawPath(Path()..moveTo(size.width * 0.55, size.height * 0.28)..quadraticBezierTo(size.width * 0.57, size.height * 0.25, size.width * 0.59, size.height * 0.28)..quadraticBezierTo(size.width * 0.61, size.height * 0.25, size.width * 0.63, size.height * 0.28), bird);
    final p1 = Path()..moveTo(0, size.height * 0.72)..quadraticBezierTo(size.width * 0.35, size.height * 0.54, size.width * 0.75, size.height * 0.69)..lineTo(size.width, size.height * 0.64)..lineTo(size.width, size.height)..lineTo(0, size.height)..close();
    canvas.drawPath(p1, Paint()..color = const Color(0xFF388E3C).withValues(alpha: 0.88));
    final p2 = Path()..moveTo(0, size.height * 0.79)..quadraticBezierTo(size.width * 0.55, size.height * 0.67, size.width, size.height * 0.81)..lineTo(size.width, size.height)..lineTo(0, size.height)..close();
    canvas.drawPath(p2, Paint()..color = const Color(0xFF1B5E20));
    final farmer = Paint()..color = const Color(0xFF0D2E10);
    final fx = size.width * 0.82, fy = size.height * 0.67;
    canvas.drawCircle(Offset(fx, fy - 14), 5, farmer);
    canvas.drawRect(Rect.fromCenter(center: Offset(fx, fy - 17), width: 12, height: 4), farmer);
    canvas.drawRect(Rect.fromCenter(center: Offset(fx, fy - 2), width: 8, height: 14), farmer);
    canvas.drawLine(Offset(fx - 8, fy - 12), Offset(fx - 4, fy + 10), farmer..strokeWidth = 2);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
