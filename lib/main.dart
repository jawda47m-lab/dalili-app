import 'package:flutter/material.dart';

void main() => runApp(DaliliApp());

class DaliliApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dalili - دليلي',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String wilaya = 'غرداية';
  String lang = 'العربية';

  final guides = [
    {'name': 'أحمد - غرداية', 'langs': 'عربية، فرنسية', 'price': '2000 دج/يوم', 'rating': '4.8'},
    {'name': 'يوسف - ورقلة', 'langs': 'عربية، إنجليزية', 'price': '2500 دج/يوم', 'rating': '4.9'},
    {'name': 'خديجة - الجزائر', 'langs': 'فرنسية، إنجليزية', 'price': '3000 دج/يوم', 'rating': '4.7'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dalili - دليلي')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('اطلب مرشدك في أي ولاية', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(label: Text('العربية'), selected: lang=='العربية', onSelected: (_) => setState(()=>lang='العربية')),
                SizedBox(width: 8),
                ChoiceChip(label: Text('Français'), selected: lang=='Français', onSelected: (_) => setState(()=>lang='Français')),
                SizedBox(width: 8),
                ChoiceChip(label: Text('English'), selected: lang=='English', onSelected: (_) => setState(()=>lang='English')),
              ],
            ),
            SizedBox(height: 16),
            DropdownButton<String>(
              value: wilaya,
              isExpanded: true,
              items: ['غرداية','ورقلة','الجزائر','قسنطينة','تلمسان','أدرار'].map((w)=>DropdownMenuItem(value:w, child:Text(w))).toList(),
              onChanged: (v)=>setState(()=>wilaya=v!),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                showDialog(context: context, builder: (_) => AlertDialog(title: Text('تم إرسال الطلب'), content: Text('الولاية: $wilaya\nاللغة: $lang\nسنتصل بك قريبا'), actions: [TextButton(onPressed: ()=>Navigator.pop(context), child: Text('حسنا'))]));
              },
              child: Text('اطلب مرشد'),
            ),
            SizedBox(height: 20),
            Text('مرشدون متاحون', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: guides.length,
                itemBuilder: (c,i) => Card(child: ListTile(title: Text(guides[i]['name']!), subtitle: Text('${guides[i]['langs']} - ${guides[i]['price']}'), trailing: Text('★ ${guides[i]['rating']}'))),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
