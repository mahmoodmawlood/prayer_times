import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart' as p;
import 'dart:math';
import 'defaultLocations.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDatabaseFactory();

  runApp(const MyApp());
}
/*
Future<void> initializeDatabaseFactory() async {
  if (!kIsWeb && Platform.isWindows) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
}  */
Future<void> initializeDatabaseFactory() async {

  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }
  else if (Platform.isWindows) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  List<Location> locations = [];
  Location? selectedPlace;

final List<Map<String, dynamic>> defaultLocations = [ ]; // Always available at start up


// location controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController latController = TextEditingController();
  TextEditingController lonController = TextEditingController();
  TextEditingController zonController = TextEditingController();
// time correction controllers
  TextEditingController fajrController = TextEditingController();
  TextEditingController sunriseController = TextEditingController();
  TextEditingController dhuhurController = TextEditingController();
  TextEditingController asrController = TextEditingController();
  TextEditingController magribController = TextEditingController();
  TextEditingController ishaController = TextEditingController();
// date controllers
  TextEditingController yearController = TextEditingController();
  TextEditingController monthController = TextEditingController();
  TextEditingController dayController = TextEditingController();
  
  int language = 0;
  String title = ' مواقيت الصلاة اعداد د. محمود خالد مولود';
  String name = 'اسم الموقع';
  String lat = 'خط العرض';
  String lon = 'خط الطول';
  String zon = 'فرق التوقيت';
  String fajr = 'الفجر';
  String sunrise = 'الشروق';
  String dhuhur = 'الظهر';
  String asr = 'العصر';
  String magrib = 'المغرب';
  String isha = 'العشاء';
  String newDate = 'أدخل أي تاريخ بين 1600 - 2600';
  String year = 'السنة';
  String month = 'الشهر';
  String day = 'اليوم';
  String add = 'اضافة';
  String addlocation = 'أضف موقع';
  String selectlocation = ' اختر موقع ';
  String del = 'حذف';
  String modify = 'تعديل';
  String modifylocation = 'تعديل موقع';
  String defaul = 'افتراضي';
  String save = 'حفظ';
  String cancel = 'الغاء';
  String sure = 'متأكد من حذف الموقع؟';
  String nolocation ='يرجى اضافة موقع';
  String defaultlocation = ' الموقع الافتراضي الآن';
  String noresultsyet = 'لا توجد نتائج الان';
  String deleted = ' تم حذف '; 
  String validvalue = ' أدخل قيم رقمية صحيحة';
  String locationmodified = ' تم تعديل بيانات الموقع ';
  String locationadded = ' تم إضافة موقع';
  String validlatitude = 'القيمة الصحيحة لخط العرض بين -90 و 90';
  String validlongitude = 'القيمة الصحيحة لخط الطول بين -180 و 180';
  String validtimezone = 'القيمة الصحيحة للتوقيت بين -12 و +14';
  String fillallspaces = 'يرجى ملئ جميع الحقول';
  String alreadyexists = 'هذا الموقع موجود';
  String deletelocation = ' حذف موقع';
  String calc = 'إحسب المواقيت';
  String restore = ''' عودة الى
  تاريخ اليوم''';  
  // Variables to store calculation results
  String _ToDay = ' ';
  String _Fajr = ' ';
  String _SunRise = ' ';
  String _Dhuhur = ' ';
  String _Asr = ' ';
  String _Maghrib = ' ';
  String _Isha = ' ';
  String err = 'لم يتم إختيار موقع';
  String text = 'التصحيح بالدقائق' ;

  
  void _setLanguage() {
    if(language == 0){
      title = 'مواقيت الصلاة اعداد د. محمود خالد مولود';
      name = 'اسم الموقع';
      lat = 'خط العرض';
      lon = 'خط الطول';
      zon = 'فرق التوقيت';
      fajr = 'الفجر';
      sunrise = 'الشروق';
      dhuhur = 'الظهر';
      asr = 'العصر';
      magrib = 'المغرب';
      isha = 'العشاء';
      newDate = 'أدخل أي تاريخ بين 1600 - 2600 ';
      year = 'السنة';
      month = 'الشهر';
      day = 'اليوم';
      add = 'اضافة';
      addlocation = 'أضف موقع';
      selectlocation = ' اختر موقع ';
      deletelocation = ' حذف موقع';
      del = 'حذف';
      modify = 'تعديل';
      modifylocation = 'تعديل موقع';
      defaul = 'افتراضي';
      save = 'حفظ';
      cancel = 'الغاء';
      sure = 'متأكد من حذف الموقع؟';
      nolocation ='يرجى اضافة موقع';
      defaultlocation = ' الموقع الافتراضي الآن';
      noresultsyet = 'لا توجد نتائج الان';
      deleted = ' تم حذف ';
      validvalue = ' أدخل قيم رقمية صحيحة';
      locationmodified = ' تم تعديل بيانات الموقع ';
      locationadded = ' تم إضافة موقع';
      validlatitude = 'القيمة الصحيحة بين -90 و 90';
      validlatitude = 'القيمة الصحيحة لخط العرض بين -90 و 90';
      validlongitude = 'القيمة الصحيحة لخط الطول بين -180 و 180';
      validtimezone = 'القيمة الصحيحة للتوقيت بين -12 و +14';
      fillallspaces = 'يرجى ملئ جميع الحقول';
      alreadyexists = 'هذا الموقع موجود';
      calc = 'إحسب المواقيت';
      text = 'التصحيح بالدقائق' ;
restore = ''' عودة الى
تاريخ اليوم'''; 
      err = 'لم يتم إختيار موقع';
    
    }else{
      title = 'Prayer times by Dr. Mahmood K. Mawlood';
      name = 'Place name';
      lat = 'Latitude';
      lon = 'Longitude';
      zon = 'Time Zone';
      fajr = 'Fajr';
      sunrise = 'Sunrise';
      dhuhur = 'Dhuhr';
      asr = 'Asr';
      magrib = 'Maghrib';
      isha = 'Isha';
      newDate = 'Enter any date between 1600 - 2600';
      year = 'Year';
      month = 'Month';
      day = 'Day';
      add = 'Add';
      addlocation = 'Add Location';
      selectlocation = ' Select a location ';
      deletelocation = ' Delete Location';
      del = 'Delete';
      modify = 'Modify';
      modifylocation = 'Modify Location';
      defaul = 'Make Default';
      save = 'Save';
      cancel = 'Cancel';
      sure = 'Sure you want delete ';
      nolocation = 'Please add a location';
      defaultlocation = 'is now the default location';
      noresultsyet = 'No results yet';
      deleted = 'deleted';
      validvalue = ' Please enter valid numerical values';
      locationmodified = ' Location Modified';
      locationadded = 'Location Added';
      validlatitude = 'Latitude must be between -90 and +90';
      validlongitude = 'Longitude must be between -180 and +180';
      validtimezone = 'Timezone must be between -12 and +14';
      fillallspaces = 'Please fill all fields';
      alreadyexists = 'Location already exists';
      calc = 'Calculate' ; 
      text='Correction minutes';
      restore = '''back to
current date''';
      err = ' No place is selected';  
      
    }
    setState(() {
      _getdata();
    });
  }
//  keep initState simple carry out calling
// calcultaion functions at start up in the 
// intializeLocation methd

@override
void initState() {
  super.initState();
  initializeLocations(); // to get default lcation
}             
// --------------------

// --------------------
void _add(){
  _Fajr = ' ';
  _SunRise = ' ';
  _Dhuhur = ' ';
  _Asr = ' ';
  _Maghrib = ' ';
  _Isha = ' ';
  setState((){
    showLocationDialog();
    }
  );  
}


void _modify(){
  _Fajr = ' ';
  _SunRise = ' ';
  _Dhuhur = ' ';
  _Asr = ' ';
  _Maghrib = ' ';
  _Isha = ' ';
  setState((){
    showLocationDialog(editing: true);
    }
  );  
}

void _delete(){
 if(selectedPlace != null){
  _Fajr = ' ';
  _SunRise = ' ';
  _Dhuhur = ' ';
  _Asr = ' ';
  _Maghrib = ' ';
  _Isha = ' ';
   confirmDeleteLocation();
  }
  setState((){
  
    }
  );  
}





// get date year month and day and calculate
 void _getdata(){
    int y = int.tryParse(yearController.text) ?? 0 ;
    int m = int.tryParse(monthController.text) ?? 0;
    int d = int.tryParse(dayController.text) ?? 0;
    if(selectedPlace != null ){
      _prayer(y, m, d, 
      selectedPlace!.latitude, 
      selectedPlace!.longitude, 
      selectedPlace!.timezone,
      selectedPlace!.fajrCorr, 
      selectedPlace!.sunriseCorr, 
      selectedPlace!.dhuhurCorr,
      selectedPlace!.asrCorr, 
      selectedPlace!.magribCorr, 
      selectedPlace!.ishaCorr,
      );

    }else{
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(err),
          duration: const Duration(seconds: 5),
        ),
      );      
    }
  }      // end of getdata
// -------------------------------------------
  void _restoreDate(){
    DateTime now = DateTime.now();
    setState(() {
      yearController.text = now.year.toString();
      monthController.text = now.month.toString();
      dayController.text = now.day.toString();
      if(selectedPlace != null){
      _prayer(
        now.year,
        now.month,
        now.day,
        selectedPlace!.latitude, 
        selectedPlace!.longitude, 
        selectedPlace!.timezone,
        selectedPlace!.fajrCorr, 
        selectedPlace!.sunriseCorr, 
        selectedPlace!.dhuhurCorr,
        selectedPlace!.asrCorr, 
        selectedPlace!.magribCorr, 
        selectedPlace!.ishaCorr,        
        );
        }else{
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(err),
              duration: const Duration(seconds: 5),
            ),
          );                
        }
      }
    );
  }      // end of getdata


// -------------------------------------------
Future<void> loadLocations() async {
  locations = await DatabaseHelper.instance.getPlaces();

  final defaultId =
      await DatabaseHelper.instance.getDefaultPlaceId();

  selectedPlace = null;

  if (defaultId != null) {
    for (final place in locations) {
      if (place.id == defaultId) {
        selectedPlace = place;
        break;
      }
    }
  }
  if (!mounted) return;
  setState(() {});
}
// -----------------------------------------------------------------------

// ----------- Initialize -------------------
Future<void> initializeLocations() async {
  DateTime now = DateTime.now();
  yearController.text = now.year.toString();
  monthController.text = now.month.toString();
  dayController.text = now.day.toString();

  // Read all locations from SQLite
  final savedLocations =
      await DatabaseHelper.instance.getPlaces();

  // Read default location ID
  int? defaultId =
      await DatabaseHelper.instance.getDefaultPlaceId()!;
  Location? defaultLocation;    

  // Find the default location

  if (defaultId != null) {
    for (final place in savedLocations) {
      if (place.id == defaultId) {
        defaultLocation = place;
        break;
      }
    }
  }

// If no saved default exists, find Mecca.
defaultLocation ??= savedLocations.firstWhere(
  (place) => place.name.toLowerCase() == 'mecca',
  orElse: () => savedLocations.first,
);

// Save the selected default ID.
if (defaultLocation.id != null) {
  await DatabaseHelper.instance
      .setDefaultPlace(defaultLocation.id!);
}


  if (!mounted) return;

if (defaultLocation != null) {

  setState(() {
    _prayer(
      now.year,
      now.month,
      now.day,
      defaultLocation!.latitude,
      defaultLocation.longitude,
      defaultLocation.timezone,
      defaultLocation!.fajrCorr,
      defaultLocation.sunriseCorr,
      defaultLocation.dhuhurCorr,
      defaultLocation!.asrCorr,
      defaultLocation.magribCorr,
      defaultLocation.ishaCorr,
     
    );
  });

}

  setState(() {
    locations = savedLocations;
    selectedPlace = defaultLocation;
//    print(selectedPlace!.latitude);
  });
}
// ----------




// **********************Show location DIalogue ************************************


Future<void> showLocationDialog({bool editing = false}) async {
  // Fill fields when modifying an existing location
  if (editing && selectedPlace != null) {
    nameController.text = selectedPlace!.name;
    latController.text = selectedPlace!.latitude.toString();
    lonController.text = selectedPlace!.longitude.toString();
    zonController.text = selectedPlace!.timezone.toString();
    fajrController.text = selectedPlace!.fajrCorr.toString();
    sunriseController.text = selectedPlace!.sunriseCorr.toString();
    dhuhurController.text = selectedPlace!.dhuhurCorr.toString();
    asrController.text = selectedPlace!.asrCorr.toString();
    magribController.text = selectedPlace!.magribCorr.toString();
    ishaController.text = selectedPlace!.ishaCorr.toString();    
  } else {
    nameController.clear();
    latController.clear();
    lonController.clear();
    zonController.clear();
    fajrController.clear();
    sunriseController.clear();
    dhuhurController.clear();
    asrController.clear();
    magribController.clear();
    ishaController.clear();
  }

  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        insetPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
        title: Text(editing ? modifylocation : addlocation,
          style: const TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
          ),
        
        content: SizedBox(
         width: 400,
         child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height:30,
              child: TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                controller: nameController,
                decoration: InputDecoration(
                  labelText: name,
                  labelStyle: TextStyle(fontSize:13, fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                ),
               ),
              ),
              SizedBox(height:3),
              SizedBox(height:30,
              child: TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                controller: latController,
                decoration: InputDecoration(
                  labelText: lat,
                  labelStyle: TextStyle(fontSize:13, fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                ),
               ),
              ),
              SizedBox(height:3),
              SizedBox(height:30,
              child: TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                controller: lonController,
                decoration: InputDecoration(
                  labelText: lon,
                  labelStyle: TextStyle(fontSize:13, fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                ),
               ),
              ),
              SizedBox(height:3),
              SizedBox(height:30,
              child: TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                controller: zonController,
                decoration: InputDecoration(
                  labelText: zon,
                  labelStyle: TextStyle(fontSize:13, fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                ),
               ),
              ),
              Text('=========================='),
              Text(text),
              SizedBox(height:3),
              SizedBox(height:30,
              child: TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                controller: fajrController,
                decoration: InputDecoration(
                  labelText: fajr,
                  labelStyle: TextStyle(fontSize:13, fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                ),
               ),
              ),
              SizedBox(height:3),
              SizedBox(height:30,
              child: TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                controller: sunriseController,
                decoration: InputDecoration(
                  labelText: sunrise,
                  labelStyle: TextStyle(fontSize:13, fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                ),
               ),
              ),
              SizedBox(height:3),
              SizedBox(height:30,
              child: TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                controller: dhuhurController,
                decoration: InputDecoration(
                  labelText: dhuhur,
                  labelStyle: TextStyle(fontSize:13, fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                ),
               ),
              ),
              SizedBox(height:3),
              SizedBox(height:30,
              child: TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                controller: asrController,
                decoration: InputDecoration(
                  labelText: asr,
                  labelStyle: TextStyle(fontSize:13, fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                ),
               ),
              ),
              SizedBox(height:3),
              SizedBox(height:30,
              child: TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                controller: magribController,
                decoration: InputDecoration(
                  labelText: magrib,
                  labelStyle: TextStyle(fontSize:13, fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                ),
               ),
              ),
              SizedBox(height:3),
              SizedBox(height:30,
              child: TextField(
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                controller: ishaController,
                decoration: InputDecoration(
                  labelText: isha,
                  labelStyle: TextStyle(fontSize:13, fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                ),
               ),
              ),

            ],
          ),
        ),
      ),
        actions: [
          // 1. Correct Cancel Button
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child:  Text(cancel),
          ),

          // 2. Correct Save / Update Button with full validation
          ElevatedButton(
            onPressed: () async {
              // Scope errors locally so they reset on every click
              List<String> errors = [];

              try {
                final name = nameController.text.trim();

                if (name.isEmpty ||
                    latController.text.trim().isEmpty ||
                    lonController.text.trim().isEmpty ||
                    zonController.text.trim().isEmpty) {
                  throw Exception(fillallspaces);
                }

                // Convert text to numerical values (throws FormatException if invalid)
                final latit = double.parse(latController.text);
                final long = double.parse(lonController.text);
                final zone = double.parse(zonController.text);
                final f = double.tryParse(fajrController.text) ?? 0.0;
                final s = double.tryParse(sunriseController.text) ?? 0.0;
                final d = double.tryParse(dhuhurController.text) ?? 0.0;
                final a = double.tryParse(asrController.text) ?? 0.0;
                final m = double.tryParse(magribController.text) ?? 0.0;
                final i = double.tryParse(ishaController.text) ?? 0.0;

                // Check that values are finite numbers
                if (!latit.isFinite || !long.isFinite || !zone.isFinite || !f.isFinite
                 || !s.isFinite || !d.isFinite || !a.isFinite || !m.isFinite || !i.isFinite) {
                  throw Exception(validvalue);
                }

                // Validate ranges
                if (latit < -90.0 || latit > 90.0) {
                  errors.add(validlatitude);
                }
                
                if (long < -180.0 || long > 180.0) {
                  errors.add(validlongitude);
                }

                if (zone < -12.0 || zone > 14.0) {
                  errors.add(validtimezone);
                }

                // If range validations failed, show snackbar and stop
                if (errors.isNotEmpty) {
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(errors.join('\n')),
                      duration: const Duration(seconds: 5),
                    ),
                  );
                  return; // Keep dialog open
                }
                
                // All values are valid: create/update Location
                final place = Location(
                  id: editing ? selectedPlace!.id : null,
                  name: name,
                  latitude: latit,
                  longitude: long,
                  timezone: zone,
                  fajrCorr: f,
                  sunriseCorr: s,
                  dhuhurCorr: d,
                  asrCorr: a,
                  magribCorr: m,
                  ishaCorr: i,
                  isDefault: editing ? selectedPlace!.isDefault : 0,
                );

                if (editing) {
                  await DatabaseHelper.instance.updatePlace(place);
                } else {
                  await DatabaseHelper.instance.insertPlace(place);
                }

                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext, true);

              } catch (e) {
                if (!mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      e is FormatException
                          ? validvalue
                          : e.toString().contains('UNIQUE')
                              ? alreadyexists
                              : e.toString().replaceFirst('Exception: ', ''),
                    ),
                  ),
                );
              }
            },
            child: Text(editing ? modify : save),
          ),
        ],
      );  // return AlertDialog
     //  */

/*return AlertDialog(
  title: const Text('Test Dialog'),
  content: SizedBox(
    width: 400,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          style: const TextStyle(fontSize: 16),
          decoration: const InputDecoration(
            labelText: 'Name',
          ),
        ),
        TextField(
          style: const TextStyle(fontSize: 16),
          decoration: const InputDecoration(
            labelText: 'Latitude',
          ),
        ),
      ],
    ),
  ),
); */



    },
  );

  if (result == true) {
    final previousId = editing ? selectedPlace?.id : null;

    await loadLocations();

    if (editing && previousId != null) {
      setState(() {
        selectedPlace = locations.firstWhere(
          (p) => p.id == previousId,
        );
      });
    }

    clearLocationFields();
    
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(editing ? locationmodified : locationadded),
      ),
    );
//    initializeLocations();
  }
}


//********************************************************* */
void clearLocationFields() {
  nameController.clear();
  latController.clear();
  lonController.clear();
  zonController.clear();
  fajrController.clear();
  sunriseController.clear();
  dhuhurController.clear();
  asrController.clear();
  magribController.clear();
  ishaController.clear();
  selectedPlace = null;
}
//*******************************Delete location dialogue */


Future<void> confirmDeleteLocation() async {

  if (selectedPlace == null) return;

  final place = selectedPlace!;

  final confirm = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title:  Text(deletelocation ),
      content: Text(sure +
        ' ${place.name}?',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(cancel),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(del),
        ),
      ],
    ),
  );

  if (confirm != true) return;

  await DatabaseHelper.instance.deletePlace(place.id!);

  await loadLocations();

  setState(() {
    selectedPlace = null;
  });

  clearLocationFields();

  if (!mounted) return;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('${place.name} ' + deleted)),
  );
}
// ---------------------------------------
/*
void _closeApp(){
  if(Platform.isAndroid){
    SystemNavigator.pop();    // android exit
  } else if(Platform.isIOS)  {
    exit(0);
  }
} */

//************************************************************* */
/*
Future<void> addLocation() async {
  try {
    final place = Location(
      name: nameController.text.trim(),
      latitude: double.parse(latController.text),
      longitude: double.parse(lonController.text),
      timezone: double.parse(zonController.text),
    );
    await DatabaseHelper.instance.insertPlace(place);
    clearLocationFields();
    await loadLocations();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Place added'),
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(alreadyexists),
      ),
    );
  }
}
*/
// end of add location

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.greenAccent, // background color for the title box
              borderRadius: BorderRadius.circular(8), // rounded corners
            ),
            child: Text(title,
              style: TextStyle(
                color: Colors.black, // text color
                fontSize: 12, fontWeight: FontWeight.bold,
              ),
            ),
          ),
          centerTitle: true, // optional
          backgroundColor: Colors.blue, // color of the AppBar itself
      ), // end of AppBar
      
      body: LayoutBuilder(
       builder:(context, constraints){
       return SingleChildScrollView( 
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight,
          ),
          child: Padding(
           padding: const EdgeInsets.all(2.0),
         child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          //mainAxisAlignment: .center,
          children: [
            Row(
              children: [
                Text('Language اللغة:', style:TextStyle(fontSize: 13, fontWeight:FontWeight.bold)),
                 Radio<int>(
                  value: 0,  groupValue: language,
                  onChanged: (value) {
                   setState(() {
                      language = value!;
                      _setLanguage();
                    });
                  },
                ),
                const Text("عربي", style:TextStyle(fontSize: 13, fontWeight:FontWeight.bold)),
                const SizedBox(width: 10), // Distance between the two options
                Radio<int>(
                  value: 1,   groupValue: language,
                  onChanged: (value) {
                    setState(() {
                      language = value!;
                      _setLanguage();
                    });
                  },
                ),
                const Text("English", style:TextStyle(fontSize: 13, fontWeight:FontWeight.bold)),
              ],
            ), 
            Text(newDate, style:TextStyle(fontSize: 13, fontWeight:FontWeight.bold)),
          
            Row(  // dates
              children:[
                ElevatedButton(
                  onPressed: _restoreDate,
                  style: ButtonStyle(backgroundColor: MaterialStateProperty.all<Color>(Colors.grey.shade300),
                    minimumSize: MaterialStateProperty.all<Size>(const Size(80,40)),
                    ),
                  child: Text(restore, 
                        style: TextStyle(color: Colors.black, fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                ), // end of button                                 
                SizedBox(width: 5),
                _inputBox(year,yearController, 35),
                SizedBox(width: 5),
                _inputBox(month,monthController, 35),
                SizedBox(width: 5),
                _inputBox(day,dayController, 35),
              ]
            ), // Row for dates
            SizedBox(height:10),
             _buildResultBox('', _ToDay, Colors.green.shade100),
// ------------------------------end of upper column---------------------------------------
// ------------------------------start of left and right column --------------------------
    
            Row( // row of bottom columns
              crossAxisAlignment: CrossAxisAlignment.start,
              children:[
                Expanded(
                child:Column(  // column of outputs
mainAxisSize: MainAxisSize.min,
  mainAxisAlignment: MainAxisAlignment.start,
                  children:[
                    ElevatedButton(
                      onPressed: _getdata,
                      style: ButtonStyle(backgroundColor: MaterialStateProperty.all<Color>(Colors.teal.shade300),
                        minimumSize: MaterialStateProperty.all<Size>(const Size(90,40)),
                        ),
                      child: Text(calc, 
                            style: TextStyle(color: Colors.black, fontSize: 13, fontWeight: FontWeight.bold),
                        ),
                      ), // end of button                                 

                    SizedBox(height:2),
                    _buildResultBox(fajr, _Fajr, Colors.grey.shade100),
                    SizedBox(height: 1),
                    _buildResultBox(sunrise, _SunRise, Colors.yellow.shade100),
                    SizedBox(height: 1),
                    _buildResultBox(dhuhur, _Dhuhur, Colors.yellow), 
                    SizedBox(height: 1),
                    _buildResultBox(asr  , _Asr, Colors.yellow.shade200),   
                    SizedBox(height: 1),
                    _buildResultBox(magrib, _Maghrib, Colors.grey.shade300),  
                    SizedBox(height: 1),
                    _buildResultBox(isha, _Isha, Colors.grey.shade400),   
                  ]
                ), // end of column of outputs     
              ), // Expanded
// *********************************************************************** 
        SizedBox(width:5),      // space between left and right sides
                Expanded(
                child:Column(  
                   mainAxisSize: MainAxisSize.min,
                   mainAxisAlignment: MainAxisAlignment.start,
                  children:[
                    Container(
                       margin: EdgeInsets.symmetric(vertical: 4),
                        padding: EdgeInsets.symmetric(vertical: 2,horizontal: 5),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.blue.shade200),
                        ),

                      child:DropdownButton<Location>(
                        alignment: Alignment.center,//Align.Center,
                        isExpanded: false, // true,
                        underline: SizedBox(), // removes underline
                        hint: Text(
                          locations.isEmpty ? nolocation : selectlocation,
                          style: TextStyle(color: Colors.black,fontSize: 14, fontWeight: FontWeight.bold ),
                        ),
                        value: selectedPlace,
                        items: locations.map((place) {
                          return DropdownMenuItem<Location>(
                            value: place,
                            child: Text(place.name),
                          );
                        }).toList(),
                        onChanged: locations.isEmpty
                            ? null
                            : (Location? place) {
                                setState(() {
                                  selectedPlace = place;
                                  _getdata();
                                });
                              },
                      ),
                    ),
        //       Text((selectedPlace!.latitude).toString(), style:TextStyle(fontSize: 13, fontWeight:FontWeight.bold)),     

                  if (selectedPlace != null) ...[
                    Text(name+' ${selectedPlace!.name}',style:TextStyle(fontSize: 13, fontWeight:FontWeight.bold)),
                    Text(lat+' ${selectedPlace!.latitude}',style:TextStyle(fontSize: 13, fontWeight:FontWeight.bold)),
                    Text(lon+' ${selectedPlace!.longitude}',style:TextStyle(fontSize: 13, fontWeight:FontWeight.bold)),
                    Text(zon+' ${selectedPlace!.timezone}',style:TextStyle(fontSize: 13, fontWeight:FontWeight.bold)),
                    SizedBox(height: 1),
                  ],
                  SizedBox(height: 5),
// Buttons
 //             Container(
   //               margin: EdgeInsets.symmetric(vertical: 2, horizontal: 5), //only(left:10),
     //             width: double.infinity,
      
/*                    child: Column(                    //Wrap(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    */
                    Wrap(
                      direction: Axis.vertical,
                      spacing: 0,
                      //runSpacing: 1,
                      children: [

                        ElevatedButton.icon(
                          //onPressed: () => showLocationDialog(),
                          onPressed: _add, //showLocationDialog,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey.shade300,
                            minimumSize: const Size(85, 32),
                            //fixedSize: const Size(85, 32),
                            padding: EdgeInsets.zero,
                            visualDensity: VisualDensity.compact,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          icon: const Icon(Icons.add),
                          label:  Text(add),
                        ),
                        SizedBox(height:5),
                        ElevatedButton.icon(
                          onPressed: selectedPlace == null
                              ? null
                              : _modify, //() => showLocationDialog(editing: true),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade200,
                            minimumSize: const Size(85, 32),
                            //fixedSize: const Size(85, 32),
                            padding: EdgeInsets.zero,
                            visualDensity: VisualDensity.compact,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),    
                          icon: const Icon(Icons.edit),
                          label:  Text(modify),
                        ),
                        SizedBox(height:5),
                        ElevatedButton.icon(
                          onPressed: _delete, //selectedPlace == null
                          //    ? null
                          //    : confirmDeleteLocation,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade200,
                            minimumSize: const Size(85, 32),
                            //fixedSize: const Size(85, 32),
                            padding: EdgeInsets.zero,
                            visualDensity: VisualDensity.compact,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          icon: const Icon(Icons.delete),
                          label: Text(del), 
                        ),
                        SizedBox(height:5),
                        ElevatedButton.icon(
                          onPressed: selectedPlace == null
                              ? null
                              : () async {
                                  await DatabaseHelper.instance.setDefaultPlace(
                                    selectedPlace!.id!,
                                  );

                                  if (!mounted) return;

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        '${selectedPlace!.name} '+ defaultlocation,
                                      ),
                                    ),
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade200,
                            minimumSize: const Size(85, 32),
                            //fixedSize: const Size(85, 32),
                            padding: EdgeInsets.zero,
                            visualDensity: VisualDensity.compact,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),      
                          icon: const Icon(Icons.star),
                          label:  Text(defaul),
                        ),
                      ], // children of wrap
                    ), // end of wrap
                //),
                  ]
                 ),   // end of column of outputs  
                ),   
              ]
            ), // end of row
          ],  // end of Column's children
        ), // end of Column
          ), // child: Padding
        ), // ConstraintedBox
      );  // SingleChildScrollView
    } // builder
      ), //LayoutBuilder
    ); // return Scaffold
  }
//// PRAYER TIMES CALCULATOR METHOD //////

  void _prayer(int y, int m, int d, double lat, double lng, double tz, double f_corr,
              double s_corr, double d_corr, double a_corr, double m_corr, double i_corr) {
  
//    List<double> altitude = [-18.0, -1.5333, -0.8333, -0.8333, -0.8333, -17.0];
    List<int> maxdays = [31,28,31,30,31,30,31,31,30,31,30,31];
    List<double> times = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0];
    double twopi = 2.0*pi;
    double glong = lng; double glat = lat;
    double zone = tz;
    String Err = '';
    bool pass = false;
    if(lat > 68.8 || lat < -66.0){
      if(language == 0){Err = 'لا يمكن حساب المواقيت لهذا الموقع';}
      if(language == 1){Err = 'Cannot calculate for this place';}
      _Fajr = Err;
      _SunRise = Err;
      _Dhuhur = Err;
      _Asr = Err;
      _Maghrib = Err;
      _Isha = Err;
   //   ScaffoldMessenger.of(context).showSnackBar(
    //  SnackBar(content: Text('${Err} ')),
      //);
      setState((){});
     ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${Err} ')),
      );

      return;
    }
    if(y%4 == 0){maxdays[1]=29;}
    if( y >= 1550 && y <= 2600 && m > 0 && m<= 12 && d > 0 
      && d <= maxdays[m-1]  ) {pass = true;}
    
    if(pass != true){  
      if(language == 0){Err =   ' خطأ اعد أدخال التاريخ  ';}
      if(language == 1){Err = ' Invalid date !!';}
      _ToDay = Err;
      _Fajr = Err; _SunRise = Err; _Dhuhur = Err; _Asr = Err;
      _Maghrib = Err; _Isha = Err;
      setState((){});
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(' ${Err} ' + calc)),
      );
      return;
    }


    double JD = julian(y, m, d);
	  double T=(JD-2451545.00)/36525.00;
	  double L0=280.466460+36000.769830*T +0.00030320*T*T;
	  double M=357.529110+35999.050290*T -0.00015370*T*T;
	  double E=0.0167086340-0.0000420370*T -0.00000012670*T*T;
	  double C = (1.9146020 - 0.0048170*T - 0.0000140*T*T)*SIND(M) + 
	  (0.0199930 - 0.0001010*T)*SIND(2.0*M) + 0.0002890*SIND(3.0*M);
	  double lambda = L0 + C;
	  double Om = 125.040 - 1934.1360*T; // omega
	  lambda = lambda - 0.005690 - 0.004780*SIND(Om);

	  double THO = 280.460618370 + 360.985647366290*(JD-2451545.00) + 
	  0.0003879330*T*T - T*T*T/38710000.00;
	  THO = limit(THO);
	  double U = T/100.0;
	  double EPS = 21.4480 + U*(-4680.930 + U*(-1.550 + U*(1999.250 + U*(-51.380 + 
				U*(-249.670 + U*(-39.050 + U*(7.120 + U*(27.870 + 
				U*(5.790 + U*2.450)))))))));		// THIS IS SECONDS' PART
	  EPS = EPS + 23.0*3600.0 + 26.0*60.0;			// EPSO IN SECONDS
	  EPS  = EPS /3600.0;	//! EPS IN DEG

	  lambda = limit(lambda);
	  double delta = ASIND(SIND(EPS) * SIND(lambda));


	  //PI=3.141592653589793D0
      double RAD=pi/180.0;
      L0=L0*RAD;
      M=M*RAD;
      EPS=EPS*RAD;
//      NOTE THAT E IS NOT IN DEGREES IT IS JUST A NUMBER
      double Y=pow(tan(EPS/2.00),2).toDouble();
      double EQT=Y*sin(2.00*L0)-2.00*E*sin(M)+4.0*E*Y*sin(M)*cos(2.00*L0) 
                -0.50*Y*Y*sin(4.00*L0)-1.250*E*E*sin(2.00*M);

      EQT=229.1830*EQT; //! in minutes
	    double Tnoon = 720 + zone*60 - glong*4 - EQT;
      int sunset = 0;
// --------------Fajr H AND TIME -------------
	double H = -18.0;
  double X = (SIND(H)-SIND(glat)*SIND(delta)) /(COSD(glat)*COSD(delta));
	double H0 = ACOSD(X);
	double Tdiff = 4.0*H0; // in minutes
	int Tfajr = ((Tnoon - Tdiff + f_corr).round()).toInt();
 	int hr = (Tfajr/60).toInt();
	int minit = (Tfajr - hr*60);
  String f = minit.toString().padLeft(2,'0');
  _Fajr    = "${hr}"+":"+ f;

// -----------------SUNRISE and SUNSET H = -0.8333D0 -----------
	H = -0.8333;
	X = (SIND(H)-SIND(glat)*SIND(delta)) /(COSD(glat)*COSD(delta));
  //   -----  CHECK FOR VALID SUNRISE/SUNSET --------
  if((X).abs() <= 1.00){ 
		H0=ACOSD(X);
	  Tdiff = H0*4.0; // minutes between sunset, sunrise and noon
    // ----------- SUNRISE TIME -----------------------
    int sunrise = ((Tnoon - Tdiff + s_corr).round()).toInt(); // minutes
    hr = (sunrise/60).toInt();
    minit = (sunrise - hr*60);
    f = minit.toString().padLeft(2,'0');
    _SunRise = "${hr}"+":"+ f;

    // ------------- SUNSET TIME ----------------------	
	  sunset = ( (Tnoon + Tdiff + m_corr).round() ).toInt(); // minutes
	  hr = (sunset/60).toInt();
	  minit = (sunset - hr*60);
    f = minit.toString().padLeft(2,'0');
    _Maghrib = "${hr}"+":"+ f;	
  }else{
    _SunRise = 'Cannot be determined';
    _Maghrib = 'Cannot be determined';  
  }

// ----------- SOLAR NOON TIME --------------------
  final Tduhur = Tnoon + d_corr;
  hr = (Tduhur.round()).toInt();
  hr = (hr/60).toInt();
	minit = (Tduhur.round()).toInt() - hr*60;
  f = minit.toString().padLeft(2,'0');
  _Dhuhur  = "${hr}"+":"+ f;	

// ------------ASR TIME ---------------------------
	int N = 1; // THE standard shadow length factor
	// a is solar altitude at Asr time given by
	double a = ATAN2D(1.0, (N + TAND((glat - delta).abs())));  // thw altititude at Asr
	X = (SIND(a) - SIND(glat)*SIND(delta))/(COSD(glat)*COSD(delta) );
	if((X.abs()) <= 1.0){
		H = ACOSD(X); // hour angle at Asr
		int Tasr = ((Tnoon + 4.0*H + a_corr).round()).toInt();
		hr = (Tasr/60).toInt();
		minit = (Tasr - hr*60).toInt();
	  f = minit.toString().padLeft(2,'0');
    _Asr     = "${hr}"+":"+ f;
	}

//! --------------Isha' H and Isha time -------------
	H = -17.0;
	X = (SIND(H)-SIND(glat)*SIND(delta)) /(COSD(glat)*COSD(delta));
	H0=ACOSD(X);
	Tdiff = 4.0*H0;  // in minutes
	int Tisha = ((Tnoon + Tdiff + i_corr).round()).toInt();
 	 hr = (Tisha/60).toInt();
	 minit = (Tisha - hr*60).toInt();
   f = minit.toString().padLeft(2,'0');
	_Isha    = "${hr}"+":"+ f;	
// --------------------------------------------------------

// --------  Isha for Saudi Arabia ---------------------
if(glat>= 16.37 && glat <= 32.23 && glong >= 34.5 && glong <= 55.68){
  int Tisha = ((sunset + 90).round()).toInt();
 	 hr = (Tisha/60).toInt();
	 minit = (Tisha - hr*60).toInt();
   f = minit.toString().padLeft(2,'0');
	_Isha    = "${hr}"+":"+ f;	   // Isha in Saudi arabi = magrib timr + 90 min
}

//
    List<String> out =    _hijree(y, m, d, lat, lng,  tz);
    String yearH = out[0];
    String monthH= out[1];
    String dayH = out[2];
    String wdayH = out[3];
//      _ToDay = "هـ"+yearH+" "+monthH+" "+dayH;
     if(language == 0){_ToDay = wdayH+" "+dayH+" "+monthH+" "+yearH+" هـ";}
     if(language == 1){_ToDay = wdayH+" "+dayH+" "+monthH+" "+yearH+" Hj";}

  setState((){});  // end of setState

  }  // end of _prayer routine

// ----------------------------------------------------------------------------
    String _wday(int yr, int mn, int dy){
    List<String> days = [];
//    if(langauge == 0) {days=['احد','اثنين','ثلاثاء','اربعاء','خميس','جمعة','سبت'];}
//    if(language == 1) {days=['Sunday','Monday','Tuesday','Wednesday','Thursday','Friday','Saturday'];}
    int yy = yr;
    int mm = mn;
    int dd = dy; 
    if(mm < 3){
      yy = yy - 1;  
      mm = mm + 12; 
    }
    int a = (yy/100.0).floor(); 
    int b = 2 - a + (a/4.0).floor(); 
    if(yy < 0){b = 0;}
    double  jd = (365.25*(yy+4716)).floor()+(30.6001*(mm+1)).floor()+ dd+ b-1524.5 + 1.5 ;
    int i = (jd - 7*(jd/7.0).toInt()).toInt();  
    
    return days[i];
    }
//  =======================END OF PRAYER ROUTINE ==================================
//
//  == ====== ==  HIJREE ROUTINE

List<String> _hijree(int y, int m, int d, double lat, double lng,  double tz){
  List<int> sgn = [1,1,0,-1,-1,-1];
  List<double> shift = [0.0, 0.0, 1.0, 0.6, 1.0, 0.0];
  List<double> altitude = [-18.0, -1.5333, -0.8333, -0.8333, -0.8333, -17.0];
  List<String> monthname = [];
  List<String> weekday = [];

  if(language==0){
    monthname = ['محرم','صفر','ربيع 1','ربيع 2','جمادى 1','جمادى 2',
      'رجب', 'شعبان','رمضان','شوال','ذوالقعدة','ذوالحجة']; 
    weekday=['احد','اثنين','ثلاثاء','اربعاء','خميس','جمعة','سبت'];
  }else{
    monthname = ['Muharram','Safar','Rabee I','Rabee II','Jumada I', 'Jumada II','Rajab',
      'Shaban','Ramadhan','Shawal','DhulQida','DhulHijja'];
    weekday=['Sunday','Monday','Tuesday','Wednesday','Thursday','Friday','Saturday'];
  }
  
  List<int> maxdays =[31,28,31,30,31,30,31,31,30,31,30,31];
  //int itest = 0;
  double twopi = 2.0*pi;
  double glong = lng; double glat = lat;
  double zone = tz; double rads = pi/180.0; double degs = 180.0/pi;
  double sinphi = sin(glat * rads);
  double cosphi = cos(glat * rads);
  glong = glong * rads;
  // DateTime now = DateTime.now();
  int gyear1 = y; int gmonth1 = m; int gday1 = d;
  int gyear2 = y; int gmonth2 = m; int gday2 = d;  
  double birth_time = 0.0;
  DateTime now = DateTime.now();
  DateTime previous_moon = now; DateTime present_moon = now; DateTime next_moon = now;
  DateTime cand_moon = now;


  int h_first = 0;  int h_day = 0; 
  double jd = julian(gyear1,gmonth1,gday1);
  int K0 = ((jd - 2451550.09765) / 29.530588853).round();
  for(int K = K0 - 3; K<= K0+3; K += 1){
    List result = birth(gyear1, gmonth1, gday1, K , zone);
    gyear2 = result[0]; gmonth2 = result[1]; gday2 = result[2]; 
    birth_time = result[3];
    double jd1 = julian(gyear1, gmonth1, gday1);
    double jd2 = julian(gyear2, gmonth2, gday2);
    double diff = jd1 - jd2;
    int hr = birth_time.floor();
    double min_part = (birth_time - hr)*60.0;
    int min = min_part.floor();
    double sec_part = (min_part - min)*60.0;
    int sec = sec_part.floor();
    if(diff>=29.0 && diff<=60.0){
        previous_moon = DateTime (gyear2, gmonth2, gday2, hr, min, sec);
      }
    if(diff>=0.0 && diff<=30.0 ){
        present_moon = DateTime (gyear2, gmonth2, gday2, hr, min, sec);
      }
    if(diff<0.0 && diff>=-30.0 ){
        next_moon = DateTime (gyear2, gmonth2, gday2, hr, min, sec);
        //break;
      }
    }
  cand_moon = present_moon;   
  do {
    gyear2 = cand_moon.year; gmonth2 = cand_moon.month; gday2 = cand_moon.day;
                                // get sunset time from function maghrib 
    double sunset = maghrib(cand_moon.year, cand_moon.month, cand_moon.day, lat, lng, zone);
    int shh = sunset.floor();                                      //     ***** sunset hourr
    int smm = ((((sunset - shh)*60)*100).round()/100).floor();     //     ***** sunset minute
      List<double> moonloc = moon(cand_moon.year, cand_moon.month , cand_moon.day.toDouble(), shh, smm, lng, lat, zone); // **** moon loc at sunset  
      double moonalt = moonloc[1];                                                                    //44.392, 35.467
      double illum = moonloc[2];
       
    //  print('Birth ${birth_time}, Sunset ${sunset}');
      if(birth_time >= sunset) { 
        h_first = cand_moon.day + 2;
        }
      if(birth_time<sunset && moonalt>2.0 && illum>0.2){
        h_first = cand_moon.day + 1;
      } else { 
        h_first = cand_moon.day + 2;
      }

    if(h_first > maxdays[gmonth2-1]){
      h_first -= maxdays[gmonth2-1];
      gmonth2 += 1; 
    }
    if(gmonth2>12){
      gmonth2 = 1;
      gyear2 += 1;
    }

    if(gyear1 == gyear2 && gmonth1 == gmonth2 && h_first <= gday1){
      h_day = 1 + gday1 - h_first;
    } 
    double jd1 = 0.0; double jd2 = 0.0;
    if(gyear1 == gyear2 && gmonth1>gmonth2) {
      jd1 = julian(gyear1, gmonth1, gday1);
      jd2 = julian(gyear2, gmonth2, h_first);
      int interval = (jd1 - jd2).toInt();
      h_day = 1 + interval;
    }

    if(gyear2 < gyear1){
      jd1 = julian(gyear1, gmonth1, gday1);
      jd2 = julian(gyear2, gmonth2, h_first);
      int interval = (jd1 - jd2).toInt();
      h_day = 1 + interval;
    }
    if(h_day<=0){
      cand_moon = previous_moon;
      continue;
    }
}while(h_day<=0);

                                      //  get hijre year from function hijree()
  List<int> result1 = hijree(gyear1,gmonth1,gday1);
  int hijre = result1[0]; int i_m = result1[1]; int d_d = result1[2];
  if((h_day - d_d) >= 22) {i_m = i_m - 1;}
  if((d_d - h_day) >= 22) {i_m = i_m + 1;}

  if(i_m > 12) {
    i_m = 1;
    hijre += 1; 
  }
                                      // get week day index id from function w_day()
  double jd1 = julian(gyear1, gmonth1, gday1) + 1.5;
  int id = (jd1 % 7).toInt();
  
//                                     //Finalize
  String hyear = '$hijre';
  String wday = '${weekday[id]}';
  String hmonth = '${monthname[i_m-1]}';
  //print('----------------');
  //print('Hijree :$hijre');
  //print(hmonth+" "+ '$h_day');
  //print(wday);
  return[hyear,hmonth,'$h_day',wday];
  
}
                                    // END of main routine

// -----------------------MAGHRIB Routine--------------------------

double maghrib(int y, int m, int d, double glat, double glong, double zone) {      // function to find sunset
    double JD = julian(y, m, d);
	  double T=(JD-2451545.00)/36525.00;
	  double L0=280.466460+36000.769830*T +0.00030320*T*T;
	  double M=357.529110+35999.050290*T -0.00015370*T*T;
	  double E=0.0167086340-0.0000420370*T -0.00000012670*T*T;
	  double C = (1.9146020 - 0.0048170*T - 0.0000140*T*T)*SIND(M) + 
	  (0.0199930 - 0.0001010*T)*SIND(2.0*M) + 0.0002890*SIND(3.0*M);
	  double lambda = L0 + C;
	  double Om = 125.040 - 1934.1360*T; // omega
	  lambda = lambda - 0.005690 - 0.004780*SIND(Om);

	  double THO = 280.460618370 + 360.985647366290*(JD-2451545.00) + 
	  0.0003879330*T*T - T*T*T/38710000.00;
	  THO = limit(THO);
	  double U = T/100.0;
	  double EPS = 21.4480 + U*(-4680.930 + U*(-1.550 + U*(1999.250 + U*(-51.380 + 
				U*(-249.670 + U*(-39.050 + U*(7.120 + U*(27.870 + 
				U*(5.790 + U*2.450)))))))));		// THIS IS SECONDS' PART
	  EPS = EPS + 23.0*3600.0 + 26.0*60.0;			// EPSO IN SECONDS
	  EPS  = EPS /3600.0;	//! EPS IN DEG

	  lambda = limit(lambda);
	  double delta = ASIND(SIND(EPS) * SIND(lambda));


	  //PI=3.141592653589793D0
      double RAD=pi/180.0;
      L0=L0*RAD;
      M=M*RAD;
      EPS=EPS*RAD;
//      NOTE THAT E IS NOT IN DEGREES IT IS JUST A NUMBER
      double Y=pow(tan(EPS/2.00),2).toDouble();
      double EQT=Y*sin(2.00*L0)-2.00*E*sin(M)+4.0*E*Y*sin(M)*cos(2.00*L0) 
                -0.50*Y*Y*sin(4.00*L0)-1.250*E*E*sin(2.00*M);

      EQT=229.1830*EQT; //! in minutes
	    double Tnoon = 720 + zone*60 - glong*4 - EQT;
	 

// -----------------SUNRISE and SUNSET H = -0.8333D0 -----------
	double H = -0.8333;
	double X = (SIND(H)-SIND(glat)*SIND(delta)) /(COSD(glat)*COSD(delta));
  //   -----  CHECK FOR VALID SUNRISE/SUNSET --------
  double sunset = 0.0;
  if((X).abs() <= 1.00){ 
		double H0=ACOSD(X);
	  double Tdiff = H0*4.0; // minutes between sunset, sunrise and noon
    // ------------- SUNSET TIME ----------------------	
	  sunset =  (Tnoon + Tdiff)/60.0 ; // hrs
  }
   return sunset;  // coincides to sunset in main
}                 // 
// ------------------ End of maghrib function

//                          Julian day routine
double julian(int year, int month, int day) {
  int iy = year; int m = month; int d = day;
  if(m < 3) {
    iy -= 1;
    m += 12;
  }
  int ia = (iy/100.0).floor();
  int ib = 2 - ia + (ia/4.0).floor();
  if(iy < 0) {ib = 0;}
  double jd = (365.25*(iy + 4716)).toInt() + (30.6001*(m + 1)).toInt() + d + ib - 1524.5;
  return jd;
}
// ----------------- End of Julian function

            // BIRTH ROUTINE  moon Birth day and time
List<dynamic> birth(int gyear1, int gmonth1,int gday1, int K, double zone) {
  double year = gyear1.toDouble();
  double month = gmonth1.toDouble();
  double day = gday1.toDouble();
    /*  double t = (year - 2000.0)/100.0;
      double dt = 0.0;
    //  if(year <948.0) { dt = 2177.0 + 497*t + 44.1*t*t;}
      if(year > 948.0){ dt = 102.0 + t*(102.0 + 25.3*t); } 
      if(year >= 2000.0 && year <= 2100.0) { dt = dt + 0.37*(year - 2100.0);}
      year = year + (month + 1.0 - y_shift)/12.0;
      
      int K = ((year - 2000.0)*12.3685).floor();
    */
  double TT = K/1236.85;
  double E = 1.0 - 0.0025160*TT - 0.00000740*TT*TT;
	double MS = 2.55340 + 29.10535670*K - .00000140*TT*TT - .000000110*TT*TT*TT;
	double MP = 201.56430 + 385.816935280*K + .01075820*TT*TT + .000012380*TT*TT*TT 
		- .0000000580*TT*TT*TT*TT;
	double F = 160.71080 + 390.670502840*K - .00161180*TT*TT - .000002270*TT*TT*TT
		+ .0000000110*TT*TT*TT*TT;
	double OM = 124.77460 - 1.563755880*K + .00206720*TT*TT + .000002150*TT*TT*TT;
	double A1 = 299.770 + 0.1074080*K - .0091730*TT*TT; 
	double A2 = 251.880 + 0.0163210*K;
	double A3 = 251.830 + 26.6518860*K;
	double A4 = 349.420 + 36.4124780*K;
	double A5 = 84.6600 + 18.2062390*K;
	double A6 = 141.740 + 53.3037710*K;
	double A7 = 207.140 + 2.45373200*K;
	double A8 = 154.840 + 7.30686000*K;
	double A9 = 34.5200 + 27.2612390*K;
	double A10= 207.190 + 0.12182400*K;
	double A11= 291.340 + 1.84437900*K;
	double A12= 161.720 + 24.1981540*K;
	double A13= 239.560 + 25.5130990*K;
	double A14= 331.550 + 3.59251800*K;
//	double JDE = 2451550.097660 + 29.5305888610*K + 0.000154370*TT*TT - 0.000000150*TT*TT*TT 
//			+ 0.000000000730*TT*TT*TT*TT;
	double JDE = 2451550.097650 + 29.5305888530*K + 0.00013370*TT*TT - 0.000000150*TT*TT*TT 
			+ 0.000000000730*TT*TT*TT*TT;

	double CORR1 = -0.40720*SIND(MP) + 0.172410*E*SIND(MS)+0.016080*SIND(2*MP) + 
			0.010390*SIND(2*F)+0.007390*E*SIND(MP-MS)-0.005140*E*SIND(MP+MS) + 
			0.002080*E*E*SIND(2*MS) - 0.001110*SIND(MP-2*F)-0.000570*SIND(MP+2*F) + 
			0.000560*E*SIND(2*MP+MS)-0.000420*SIND(3*MP)+0.000420*E*SIND(MS+2*F) + 
			0.000380*E*SIND(MS-2*F)-0.000240*E*SIND(2*MP-MS)-0.000170*SIND(OM) - 
			0.000070*SIND(MP+2*MS)+0.000040*SIND(2*MP-2*F)+0.000040*SIND(3*MS) + 
			0.000030*SIND(MP+MS-2*F)+0.000030*SIND(2*MP+2*F)-0.000030*SIND(MP+MS+2*F) + 
			0.000030*SIND(MP-MS+2*F)-0.000020*SIND(MP-MS-2*F)-0.000020*SIND(3*MP+MS)+ 
			0.000020*SIND(4*MP);
	double CORR2 = (325*SIND(A1)+ 165*SIND(A2)+164*SIND(A3)+126*SIND(A4)+110*SIND(A5)+62*SIND(A6) + 
			60*SIND(A7) + 56*SIND(A8) + 47*SIND(A9)+42*SIND(A10)+40*SIND(A11)+37*SIND(A12) + 
			35*SIND(A13)+23*SIND(A14))/1000000.0;
	JDE = JDE + CORR1 + CORR2; // zone/24 is added later  to make local time
  double yearApprox = 2000.0 + (JDE - 2451545.0) / 365.2425;
  double dt = deltaTSeconds(yearApprox);
  double JD = JDE - dt / 86400.0;
  JD = JD + 0.5 + zone/24.0;   // now it is local JD
	int ZZ = JD.toInt();
	double FF = JD - ZZ;
  int AA = 0;
  if(ZZ < 2299161){
    AA = ZZ;
  }else{
    int ALF = ((ZZ-1867216.250)/36524.250).toInt();
    AA = ZZ + 1 + ALF - (ALF/4.0).floor();
  }
  int BB = AA + 1524;
	int CC = ((BB-122.10)/365.250).floor();
	int DD = (365.25*CC).floor();
	int EE = ((BB-DD)/30.60010).floor();

	day = BB - DD + FF - (30.60010*EE).floor();  //  day is double
  int mon = 0; int yr = 0;
  if(EE < 14){mon = EE - 1; }
  if(EE >= 14){mon = EE - 13;}
  if(mon > 2){
    yr = CC - 4716;
  }else{
    yr = CC - 4715;
  }
  double time = day - day.floor();  // decimal part = fraction of a day
  time = 24*time*3600.0 - dt;
  double hr_part = time/3600.0;
  int hr = hr_part.floor();
  double min_part = (hr_part - hr)*60.0;
  int min = min_part.floor();
  double sec_part = (min_part - min)*60.0;
  int sec = sec_part.floor();
  return[yr, mon, day.floor(), hr_part];

//coincides in main to [gyear2, gmonth2, gday2, birth_time]

}
// ------------------------ End of birth date ----

// ------ sin(degrees)
double SIND(double x){
  return sin(x*pi/180.0);
}

//  ********************* HIJREE ROUTINE **********************
List<int> hijree(int gyear1, int gmonth1, int gday1){
  int y = gyear1;
  int m = gmonth1;
  int dd = gday1;
  int mm = m;
  int yy = y;
  int month = 0;
  int day = 0;
  int year = 0;
  if(m < 3){
    y = y - 1;
    m = m + 12;
  }
  int alfa = (y/100.0).floor();
  int beta = 2 - alfa + (alfa/4.0).floor();
  int b = (365.25*y).floor() + (30.6001*(m+1)).floor() + dd + 1722519 + beta;
  int c = ((b - 122.1)/365.25).floor();
  int d = (365.25*c).floor();
  int e = ((b - d)/30.6001).floor();
  day = b - d - (30.6001*e).floor();
  if(e < 14){month = e - 1;}
  if(e < 14){month = e - 1;} 
  if(e > 13){month = e - 13;}
  if(month > 2){year = c - 4716;} 
  if(month < 3){year = c - 4715;} 
  int w = 2; 
  if((year % 4) ==0){w = 1;} 
  int n = (275*month/9.0).floor() - w*((month+9)/12.0).floor() + day - 30; 
  int a = year - 623; 
  b = (a/4.0).floor(); 
  c = a % 4;
  double c1 = 365.2501*c; 
  int c2 = c1.floor(); 
  if( c1-c2 > 0.5){c2 = c2 + 1;} 
  int Dp = 1461*b + 170 + c2; 
//! print*,' Dp ', Dp
  int q = (Dp/10631.0).floor(); 
  int r = Dp % 10631; 
  int j = (r/354.0).floor(); 
  double k = (r % 354).toDouble(); 
  int o = ((11*j + 14)/30.0).floor(); 

  int h = 30*q + j + 1; 
  double jj = k - o + n - 1; 
//!if (h<0)h = 0.
//!print*,' jj 1 ',jj
//!if (jj<0)jj=354+jj
//!print*,' h ',h
//!print*,' jj ',jj
  int cl = 0;
  int dl = 0;
  if(jj > 354.0){  
    cl = (h % 30); 
    dl = 11*cl + 3; 
    dl = (dl % 30); 
    //!print*,' dl ',dl
      if(dl < 19){ 
		    jj = jj - 354; 
		    h = h + 1; 
      }
      if(dl > 18){
        jj = jj - 355; 
        h = h + 1; 
      }
   }
   if(jj == 0){
     jj = 355; 
     h = h - 1; 
  }
  int s =((jj-1)/29.5).floor(); 
  m = 1 + s; 
  d = (jj-29.5*s).floor(); 
  if(jj == 355){
    m = 12; 
    d = 30; 
  }

  return[h, m, d];
}
// ***************************************

//********************************moon routine*********************************************************
//   CALCULATE AZIMUTH ALTITUDE AND ILLUMINATION OF THE MOON AT THE GIVEN INSTANT  

List<double> moon(int IY, int M, double D, int hr, int MIN, double LONG, double FI, double zone){
  //List<int> maxdays =[31,28,31,30,31,30,31,31,30,31,30,31];
  List<int>values = [0,2,2,0,0,0,2,2,2,2,0,1,0,2,0,0,4,0,4,2,2,1,1,2,2,4,2,0,2,2,1,2, 
		0,0,2,2,2,4,0,3,2,4,0,2,2,2,4,0,4,1,2,0,1,3,4,2,0,1,2,2, 
		0,0,0,0,1,0,0,-1,0,-1,1,0,1,0,0,0,0,0,0,1,1,0,1,-1,0,0,0,1,0,-1,0,-2, 
		1,2,-2,0,0,-1,0,0,1,-1,2,2,1,-1,0,0,-1,0,1,0,1,0,0,-1,2,1,0,0, 
		1,-1,0,2,0,0,-2,-1,1,0,-1,0,1,0,1,1,-1,3,-2,-1,0,-1,0,1,2,0,-3,-2,-1,-2,1,0, 
		2,0,-1,1,0,-1,2,-1,1,-2,-1,-1,-2,0,1,4,0,-2,0,2,1,-2,-3,2,1,-1,3,-1, 
		0,0,0,0,0,2,0,0,0,0,0,0,0,-2,2,-2,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0, 
		0,0,0,-2,2,0,2,0,0,0,0,0,0,-2,0,0,0,0,-2,-2,0,0,0,0,0,0,0,-2];
  int rows = 60;
  int cols = 4;
  List<List<int>> IARG1 = List.generate(rows, (i) => List.filled(cols, 0));
  for (int i = 0; i < values.length; i++) {
    int row = i % rows;
    int col = i ~/ rows;
    IARG1[row][col] = values[i];
  }
  List<int> values1 = [0,0,0,2,2,2,2,0,2,0,2,2,2,2,2,2,2,0,4,0,0,0,1,0,0,0,1,0,4,4, 
		0,4,2,2,2,2,0,2,2,2,2,4,2,2,0,2,1,1,0,2,1,2,0,4,4,1,4,1,4,2, 
		0,0,0,0,0,0,0,0,0,0,-1,0,0,1,-1,-1,-1,1,0,1,0,1,0,1,1,1,0,0,0,0, 
		0,0,0,0,-1,0,0,0,0,1,1,0,-1,-2,0,1,1,1,1,1,0,-1,1,0,-1,0,0,0,-1,-2, 
		0,1,1,0,-1,-1,0,2,1,2,0,-2,1,0,-1,0,-1,-1,-1,0,0,-1,0,1,1,0,0,3,0,-1, 
		1,-2,0,2,1,-2,3,2,-3,-1,0,0,1,0,1,1,0,0,-2,-1,1,-2,2,-2,-1,1,1,-1,0,0, 
		1,1,-1,-1,1,-1,1,1,-1,-1,-1,-1,1,-1,1,1,-1,-1,-1,1,3,1,1,1,-1,-1,-1,1,-1,1, 
		-3,1,-3,-1,-1,1,-1,1,-1,1,1,1,1,-1,3,-1,-1,1,-1,-1,1,-1,1,-1,-1,-1,-1,-1,-1,1];
  List<List<int>> IARG2 = List.generate(rows, (i) => List.filled(cols, 0));
    for (int i = 0; i < values1.length; i++) {
    int row = i % rows;
    int col = i ~/ rows;
    IARG2[row][col] = values1[i];
  }    
  List<double> SIN1 = [6288774.00, 1274027.00,658314.00,213618.00,-185116.00,-114332.00,58793.00, 
		57066.00, 53322.00,45758.00,-40923.00,-34720.00,-30383.00,15327.00,-12528.00,10980.00, 
		10675.00,10034.00,8548.00,-7888.00,-6766.00,-5163.00,4987.00,4036.00,3994.00, 
		3861.00,3665.00,-2689.00,-2602.00,2390.00,-2348.00,2236.00,-2120.00,-2069.00, 
		2048.00,-1773.00,-1595.00,1215.00,-1110.00,-892.00,-810.00,759.00,-713.00,-700.00, 
		691.00, 596.00,549.00,537.00,520.00,-487.00,-399.00,-381.00,351.00,-340.00,330.00, 
		327.00,-323.00,299.00,294.00, 0.00];
  
  List<double> COS1 = [-20905355.00,-3699111.00,-2955968.00,-569925.00,48888.00,-3149.00,246158.00, 
		-152138.00,-170733.00,-204586.00,-129620.00,108743.00,104755.00,10321.00,0.00, 
		79661.00,-34782.00,-23210.00,-21636.00,24208.00,30824.00,-8379.00,-16675.00,-12831.00, 
		-10445.00,-11650.00,14403.00,-7003.00,0.00,10056.00,6322.00,-9884.00,5751.00,0.00, 
		-4950.00,4130.00,0.00,-3958.00,0.00,3258.00,2616.00,-1897.00,-2117.00,2354.00,0.00,0.00, 
		-1423.00,-1117.00,-1571.00,-1739.00,0.00,-4421.00,0.00,0.00,0.00,0.00,1165.00,0.00,0.00, 
		8752.00];
  
  List<double> SIN2 = [5128122.00, 280602.00,277693.00,173237.00,55413.00,46271.00,32573.00,17198.00,9266.00, 
		8822.00,8216.00,4324.00,4200.00,-3359.00,2463.00,2211.00,2065.00,-1870.00,1828.00,-1794.00, 
		-1749.00,-1565.00,-1491.00,-1475.00,-1410.00,-1344.00,-1335.00,1107.00,1021.00,833.00,777.00, 
		671.00,607.00,596.00,491.00,-451.00,439.00,422.00,421.00,-366.00,-351.00,331.00,315.00,302.00, 
		-283.00,-229.00,223.00,223.00,-220.00,-220.00,-185.00,181.00,-177.00,176.00,166.00,-164.00, 
		132.00,-119.00,115.00,107.00];
  
  List<int> values2 = [0,-2,0,0,0,0,-2,0,0,-2,-2,-2,0,2,0,2,0,0,-2,0,2,0,0,-2,0,-2,0,0,2,-2,0, 
		-2,0,0,2,2,0,-2,0,2,2,-2,-2,2,2,0,-2,-2,0,-2,-2,0,-1,-2,1,0,0,-1,0,0,2,0,2, 
		0,0,0,0,1,0,1,0,0,-1,17*0,2,0,2,1,0,-1,0,0,0,1,1,-1,6*0,-1,-1,0,0,0,1,0,0,1,0,0,0, 
		-1,1,-1,-1,0,-1, 
		5*0,1,0,0,1,0,1,0,-1,0,1,-1,-1,1,2,-2,0,2,2,1,0,0,-1,0,-1,0,0, 
		1,0,2,-1,1,0,1,0,0,1,2,1,-2,0,1,0,0,2,2,0,1,1,0,0,1,-2,1,1,1,-1,3,0, 
		0,2,2,0,0,0,2,2,2,2,0,2,2,0,0,2,0,2,0,2,2,2,0,2,2,2,2,0,0,2,0, 
		0,0,-2,2,2,2,0,2,2,0,2,2,0,0,0,2,0,2,0,2,-2,0,0,0,2,2,0,0,2,2,2,2, 
		1,2,2,2,0,0,2,1,2,2,0,1,2,0,1,2,1,1,0,1,2,2,0,2,0,0,1,0,1,2,1, 
		1,1,0,1,2,2,0,2,1,0,2,1,1,1,0,1,1,1,1,1,0,0,0,0,0,2,0,0,2,2,2,2];
  rows = 63;
  cols = 5;
  List<List<int>> IARG22 = List.generate(rows, (i) => List.filled(cols, 0));
  for (int i = 0; i < values2.length; i++) {
    int row = i % rows;
    int col = i ~/ rows;
    IARG22[row][col] = values2[i];
  }
  
  List<double> values3 = [-171996.00,-13187.00,-2274.00,2062.00,1426.00,712.00,-517.00,-386.00,-301.00, 
		217.00,-158.00,129.00,123.00,63.00,63.00,-59.00,-58.00,-51.00,48.00,46.00,-38.00, 
		-31.00,29.00,29.00,26.00,-22.00,21.00,17.00,16.00,-16.00,-15.00, 
		-13.00,-12.00,11.00,-10.00,-8.00,7.00,-7.00,-7.00,-7.00,6.00,6.00,6.00,-6.00,-6.00, 
		5.00,-5.00,-5.00,-5.00,4.00,4.00,4.00,-4.00,-4.00,-4.00,3.00,...List.filled(7,-3.00), 
		-174.200,-1.600,-.200,.200,-3.400,.100,1.200,-.400,0.00,-.500,0.00,.100,0.00,0.00,.100, 
		0.00,-.100,...List.filled(10,0.00),-.100,0.00,.100,...List.filled(33,0.00)];

  rows = 63;
  cols = 2;
  List<List<double>> SIN22 = List.generate(rows, (i) => List.filled(cols, 0));
  for (int i = 0; i < values3.length; i++) {
    int row = i % rows;
    int col = i ~/ rows;
    SIN22[row][col] = values3[i];
  }

  List<double> values4 = [92025.00,5736.00,977.00,-895.00,54.00,-7.00,224.00,200.00,129.00,-95.00,0.00,-70.00, 
		-53.00,0.00,-33.00,26.00,32.00,27.00,0.00,-24.00,16.00,13.00,0.00,-12.00,0.00,0.00,-10.00, 
		0.00,-8.00,7.00,9.00, 
		7.00,6.00,0.00,5.00,3.00,-3.00,0.00,3.00,3.00,0.00,-3.00,-3.00,3.00,3.00,0.00,3.00,3.00,3.00,
		...List.filled(14,0.00), 8.900,-3.100,-.500,.500,-.100,0.00,-.600,0.00,-.100,.300,...List.filled(53,0.00)];

  List<List<double>> COS22 = List.generate(rows, (i) => List.filled(cols, 0));
  for (int i = 0; i < values4.length; i++) {
    int row = i % rows;
    int col = i ~/ rows;
    COS22[row][col] = values4[i];
  }


  double Z = hr.toDouble();
 
  int YEAR = IY;    // FOR FURTHER CALCULATIONS 
  int MONTH = M;
  double TIM = Z;
	// convert time to Universal Time and minutes to hours 
	Z = Z + MIN/60.0 - zone;
	// Z = DINT(Z/100.D0) + DMOD(Z,100.D0)/60.D0 
	D = D + Z/24.0;
//   calculate DT IN SECOND for Dynamical Time and add it to Day D
	double DT = 0.0;
    double T = (IY - 2000.0)/100.0;
	if(IY < 948) {DT = 2177 + 497*T + 44.1*T*T;}
	if(IY > 948) {DT = 102+T*(102 + 25.3*T);} 
	if(IY>=2000 && IY<=2100) {DT = DT + 0.37*(IY - 2100);}
	D = D + DT/86400.0;
	if(M < 3) { 
		IY = IY - 1;
		M = M + 12;
	}
	int IA = (IY/100.0).floor();
	int IB = 2 - IA + (IA/4.00).floor();
	if(IY < 0) {IB = 0;}
	double JD = (365.250*(IY+4716)).toInt() + (30.60010*(M+1)).toInt() + D + IB - 1524.5;
//	JDE= INT(365.25D0*(IY+4716))+INT(30.6001D0*(M+1)) + D+DT/86400.D0 +IB - 1524.5
//	WRITE(*,*) JD
	T = (JD - 2451545.0)/36525.0;
	double THO = 280.460618370 + 360.98564736629*(JD-2451545.00)+ 
		0.0003879330*T*T - T*T*T/38710000.0;
	// Limit the value of THO between 0 and 360.
    THO = limit(THO);  // call function limit()
//!	PRINT*,' T  tho = ', T, THO
//! MOON ARGUMENTS	
	double LP = 218.31644770 + 481267.881234210*T - 0.00157860*T*T + T*T*T/538841.0 - T*T*T*T/65194000.0;
	double DM = 297.85019210 + 445267.11140340*T - 0.00188190*T*T + T*T*T/545868.0 - T*T*T*T/113065000.0;
	double MS = 357.52910920 + 35999.05029090*T - 0.00015360*T*T + T*T*T/24490000.0;
	double MP = 134.96339640 + 477198.86750550*T + 0.00874140*T*T + T*T*T/69699.0 -	T*T*T*T/14712000.0;
	double F = 93.27209500 + 483202.01752330*T - 0.00365390*T*T - T*T*T/35260000 + T*T*T*T/863310000.0;
    LP = limit(LP);
    DM = limit(DM);
    MS = limit(MS);
    MP = limit(MP);
    F = limit(F);
    double A1 = 119.750 + 131.8490*T;
	double A2 = 53.090 + 479264.2900*T;
	double A3 = 313.450 + 481266.4840*T;
    A1 = limit(A1);
    A2 = limit(A2);
    A3 = limit(A3);
    double E = 1.0 - 0.0025160*T - 0.00000740*T*T;

	double SUML = 0.0;
	double SUMR = 0.0;
	for(int I = 0; I<= 59; I++){
		double COFSIN = SIN1[I]*pow(E, IARG1[I][1].abs());
		double COFCOS = COS1[I]*pow(E, IARG1[I][1].abs());
		double ARG = IARG1[I][0]*DM + IARG1[I][1]*MS + IARG1[I][2]*MP + IARG1[I][3]*F;
        SUML = SUML + COFSIN*SIND(ARG);
		SUMR = SUMR + COFCOS*COSD(ARG);
    }
	double SUMB = 0.0;
	for(int I = 0; I <= 59; I++){
		double COFSIN = SIN2[I]*pow(E, IARG2[I][1].abs());
		double ARG = IARG2[I][0]*DM + IARG2[I][1]*MS + IARG2[I][2]*MP + IARG2[I][3]*F;
		SUMB = SUMB + COFSIN*SIND(ARG);
	}
// the additive terms to suml and sumb
	SUML = SUML + 3958.0*SIND(A1)+1962.0*SIND(LP-F) + 318.0*SIND(A2);
	SUMB = SUMB - 2235.0*SIND(LP)+ 382.0*SIND(A3) + 175.0*SIND(A1-F) + 
		175.0*SIND(A1+F) + 127.0*SIND(LP-MP) - 115.0*SIND(LP+MP);
	double LAMDA = LP + SUML/1.0e6;
	double BETA = SUMB/1.0e6;
	double DELTA = 385000.560 + SUMR/1000.0;
// Chapter 22
	DM = 297.850360 + 445267.1114800*T - 0.00191420*T*T + T*T*T/189474.0;
	MS = 357.527720 + 35999.0503400*T - 0.00016030*T*T - T*T*T/300000.0;
	MP = 134.962980 + 477198.8673980*T + 0.00869720*T*T + T*T*T/56250.0;
	F  = 93.271910 + 483202.0175380*T - 0.00368250*T*T + T*T*T/327270.0;
	double OM = 125.044520 - 1934.1362610*T + 0.00207080*T*T + T*T*T/450000.0;
	double SUM1 = 0.0;
	double SUM2 = 0.0;
	for( int I = 1; I<= 62; I++){
		double COFSIN = SIN22[I][0]+SIN22[I][1]*T;
		double COFCOS = COS22[I][0]+COS22[I][1]*T;
		double ARG = IARG22[I][0]*DM + IARG22[I][1]*MS + IARG22[I][2]*MP + IARG22[I][3]*F +   
			  IARG22[I][4]*OM;
		SUM1 = SUM1 + COFSIN*SIND(ARG);
		SUM2 = SUM2 + COFCOS*COSD(ARG);
	}
	double DEPSI = SUM1/10000.0;		// IN SECONDS
	double DEPSILON  = SUM2/10000.0;   // IN SECONDS
	double U = T/100.0;
	double EPSO = 21.4480 + U*(-4680.930 + U*(-1.550 + U*(1999.250 + U*(-51.380 + 
					U*(-249.670 + U*(-39.050 + U*(7.120 + U*(27.870 + 
					U*(5.790 + U*2.450)))))))));		// THIS IS SECONDS' PART
	EPSO = EPSO + 23.0*3600.0 + 26.0*60.0;			// EPSO IN SECONDS
	double EPS  = (EPSO + DEPSILON)/3600.0;     	//      EPS IN DEG
// Chapter 13
// Azimuth and Elevation of moon
	LAMDA = LAMDA + DEPSI/3600.0;
	double ALFA = ATAN2D(SIND(LAMDA)*COSD(EPS)-TAND(BETA)*SIND(EPS),COSD(LAMDA));
	double DEL  = ASIND(SIND(BETA)*COSD(EPS) + COSD(BETA)*SIND(EPS)*SIND(LAMDA));
	double H = THO + LONG - ALFA;  // LONg IS OBSERVER LONGITUDE AND FI IS HIS LATITUDE, BOTH MUST BE KNOWN
	double AZIMUTH = ATAN2D(SIND(H),(COSD(H)*SIND(FI) - TAND(DEL)*COSD(FI)));
	double ALTITUDE  = ASIND(SIND(FI)*SIND(DEL)+COSD(FI)*COSD(DEL)*COSD(H));
	AZIMUTH = ((AZIMUTH+180.0)*100).round()/100;
	ALTITUDE = (ALTITUDE*100).round()/100;

//!------------------------------------------------------------------
//! ...............ILLUMINATED FRACTION OF MOOD......................
//!...............          CHAPTER 48           ....................
//!...............      EQS. 48.1  AND 48.4      ....................
	double II = 180.0 - DM -6.2890*SIND(MP) + 2.10*SIND(MS) - 1.2740*SIND(2.0*DM-MP) 
		- 0.658*SIND(2.0*DM) - 0.2140*SIND(2.0*MP) - 0.110*SIND(DM);  
	double ILU = 0.50*(1.0 + COSD(II));
    ILU = (ILU*10000).round()/100;	// already converted to percent therefore not divided by 1000
//    print('Illium fraction ${ILU*100}  %');
//!	PRINT*,' ------------ILLUMINATED FRACTION OF MOON---------------'
//!	PRINT*,' '
//	WRITE(*,'("  ILLUMINATION ", F8.3,"%")')ILU*100.

return [AZIMUTH, ALTITUDE, ILU];
}

//        -----  PAUSE  FUNCTION ---
void pause(){
  print(' press Enter to continue ...');
  stdin.readLineSync();
} 
double limit(double x){
  do  {
    if(x >= 0.0 && x<= 360.0){return x;}
    if(x < 0.0) { x += 360.0;}
    if(x > 360.0){x -= 360.0;}
  } while (true);
}

//double SIND(double x){
//  return sin(x*pi/180.0);
//}

double COSD(double x){
  return cos(x*pi/180.0);
}
double TAND(double x){
    return tan(x*pi/180.0);
}
double ATAN2D(double x, double y){
    return atan2(x, y)*180.0/pi;
}
double ASIND(double x){
    return asin(x)*180.0/pi;
}
double ACOSD(double x){
    return acos(x)*180.0/pi;
}

double deltaTSeconds(double year) {
  // year is decimal year, e.g. 1071.5
  if (year < -500) {
    double u = (year - 1820.0) / 100.0;
    return -20.0 + 32.0 * u * u;
  } else if (year < 500) {
    double u = year / 100.0;
    return 10583.6 - 1014.41 * u + 33.78311 * u * u - 5.952053 * pow(u, 3)
        - 0.1798452 * pow(u, 4) + 0.022174192 * pow(u, 5) + 0.0090316521 * pow(u, 6);
  } else if (year < 1600) {
    double u = (year - 1000.0) / 100.0;
    return 1574.2 - 556.01 * u + 71.23472 * u * u + 0.319781 * pow(u, 3)
        - 0.8503463 * pow(u, 4) - 0.005050998 * pow(u, 5) + 0.0083572073 * pow(u, 6);
  } else if (year < 1700) {
    double t = year - 1600.0;
    return 120.0 - 0.9808 * t - 0.01532 * t * t + pow(t, 3) / 7129.0;
  } else if (year < 1800) {
    double t = year - 1700.0;
    return 8.83 + 0.1603 * t - 0.0059285 * t * t + 0.00013336 * pow(t, 3)
        - pow(t, 4) / 1174000.0;
  } else if (year < 1860) {
    double t = year - 1800.0;
    return 13.72 - 0.332447 * t + 0.0068612 * t * t + 0.0041116 * pow(t, 3)
        - 0.00037436 * pow(t, 4) + 0.0000121272 * pow(t, 5)
        - 0.0000001699 * pow(t, 6) + 0.000000000875 * pow(t, 7);
  } else if (year < 1900) {
    double t = year - 1860.0;
    return 7.62 + 0.5737 * t - 0.251754 * t * t + 0.01680668 * pow(t, 3)
        - 0.0004473624 * pow(t, 4) + pow(t, 5) / 233174.0;
  } else if (year < 1920) {
    double t = year - 1900.0;
    return -2.79 + 1.494119 * t - 0.0598939 * t * t + 0.0061966 * pow(t, 3)
        - 0.000197 * pow(t, 4);
  } else if (year < 1941) {
    double t = year - 1920.0;
    return 21.20 + 0.84493 * t - 0.076100 * t * t + 0.0020936 * pow(t, 3);
  } else if (year < 1961) {
    double t = year - 1950.0;
    return 29.07 + 0.407 * t - (t * t) / 233.0 + (t * t * t) / 2547.0;
  } else if (year < 1986) {
    double t = year - 1975.0;
    return 45.45 + 1.067 * t - (t * t) / 260.0 - (t * t * t) / 718.0;
  } else if (year < 2005) {
    double t = year - 2000.0;
    return 63.86 + 0.3345 * t - 0.060374 * t * t + 0.0017275 * pow(t, 3)
        + 0.000651814 * pow(t, 4) + 0.00002373599 * pow(t, 5);
  } else if (year < 2050) {
    double t = year - 2000.0;
    return 62.92 + 0.32217 * t + 0.005589 * t * t;
  } else {
    double u = (year - 1820.0) / 100.0;
    return -20.0 + 32.0 * u * u; // rough extrapolation for years >= 2050
  }



} // END of UI build Widget
} // END of State





// ***************************************************
Widget _inputBox(String label, TextEditingController controller, double w) {
  return Expanded(
    child: SizedBox(
 //       width: w, // 65,
        height: 30,
        child: TextField(
        textAlign: TextAlign.center,
        textAlignVertical: TextAlignVertical.center,
         
        style: TextStyle(color: Colors.black, fontSize: 13, fontWeight: FontWeight.bold),
        controller: controller,
        decoration: InputDecoration(filled: true, fillColor: Colors.lightBlue[200],
          labelText: label,
          floatingLabelAlignment: FloatingLabelAlignment.center,
          labelStyle: TextStyle(fontSize:13, fontWeight: FontWeight.bold),
          border: OutlineInputBorder(),
          contentPadding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        ),
        keyboardType: TextInputType.numberWithOptions(decimal: true),
        ),
    ),
  );
  }


    Widget _buildResultBox(String title, String value, Color fill ) {
    return  Container(
//      margin: EdgeInsets.all(10), //only(left:10),
      margin: EdgeInsets.symmetric(vertical: 2, horizontal: 5), //only(left:10),
      width: double.infinity,//500,
      height:35,
      padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: fill, //Colors.grey[100],
        border: Border.all(color: Colors.blue),
        borderRadius: BorderRadius.circular(8),
      ),
      
       child:Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
           Text(
            title,
            style: TextStyle(fontSize:12, fontWeight: FontWeight.bold),
          ),
          SizedBox(width: 8), 
      //    Expanded(        
            Text(value.isNotEmpty ? value : ' ',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
        //  ),
        ],
      ),
      );
  
  }
// ------------------------------

Widget buildInputField({
  required TextEditingController controller,
  required String label,
  TextInputType keyboardType = TextInputType.text,
}) {
  return TextField(
    controller: controller,
    keyboardType: keyboardType,
    decoration: InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
    ),
  );
}


class Location{
  final int? id;
  final String name;
  final double latitude;
  final double longitude;
  final double timezone;
  final double fajrCorr;
  final double sunriseCorr;
  final double dhuhurCorr;
  final double asrCorr;
  final double magribCorr;
  final double ishaCorr;
  int isDefault;
  Location({
    this.id, 
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.timezone, 
    this.fajrCorr = 0.0,
    this.sunriseCorr = 0.0,
    this.dhuhurCorr = 0.0,
    this.asrCorr = 0.0,
    this.magribCorr = 0.0,
    this.ishaCorr = 0.0,
    this.isDefault = 0,
  });
  // create map of the class objects inorder to save in sqflite
  Map<String, dynamic> toMap(){
    return{'id':id, 'name':name, 'latitude':latitude, 'longitude':longitude,
            'timezone':timezone, 'fajrCorr':fajrCorr, 'sunriseCorr':sunriseCorr,
            'dhuhurCorr':dhuhurCorr, 'asrCorr':asrCorr, 'magribCorr':magribCorr,
            'ishaCorr':ishaCorr, 'isDefault':isDefault,};
}
  //render map to class objects to use in flutter
  factory Location.fromMap(Map<String, dynamic>map){
    return Location(id:map['id'], name:map['name'], latitude:map['latitude'],
          longitude:map['longitude'], timezone:map['timezone'], fajrCorr:map['fajrCorr'],
          sunriseCorr:map['sunriseCorr'], dhuhurCorr:map['dhuhurCorr'], asrCorr:map['asrCorr'],
          magribCorr:map['magribCorr'], ishaCorr:map['ishaCorr'], isDefault:map['isDefault']?? 0);
  }
}
// -------------------------------------------------

// Database helper function -class-
class DatabaseHelper{
  static final DatabaseHelper instance = DatabaseHelper._init();
  DatabaseHelper._init();
  static Database? _database;

 Future<Database> get database async {
  if(_database != null) return _database!;
  _database = await _initializeDB();
  return _database!;
 }
/*
  Future<Database>_initializeDB() async{
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'locations.db');
    final db = await openDatabase(   //return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE locations(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL COLLATE NOCASE UNIQUE,
            latitude REAL NOT NULL,
            longitude REAL NOT NULL,
            timezone REAL NOT NULL,
            fajrCorr REAL NOT NULL,
            sunriseCorr REAL NOT NULL,
            dhuhurCorr REAL NOT NULL,
            asrCorr REAL NOT NULL,
            magribCorr REAL NOT NULL,
            ishaCorr REAL NOT NULL,
            isDefault INTEGER NOT NULL DEFAULT 0
          ) 
          ''');
// this is for the default place
        await db.execute('''
          CREATE TABLE app_settings (
            id INTEGER PRIMARY KEY CHECK (id = 1),
            default_place_id INTEGER
          )
          ''');  
      }
    );  
    // 
    await insertDefaultLocations(db);

    return db;
  }
*/

Future<Database> _initializeDB() async {

  final factory = (!kIsWeb && Platform.isWindows)
      ? databaseFactoryFfi
      : databaseFactory;

  final dbPath = await factory.getDatabasesPath();
  final path = p.join(dbPath, 'locations.db');

  final db = await factory.openDatabase(
    path,
    options: OpenDatabaseOptions(
      version: 1,
      onCreate: (db, version) async {

        await db.execute('''
          CREATE TABLE locations(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL COLLATE NOCASE UNIQUE,
            latitude REAL NOT NULL,
            longitude REAL NOT NULL,
            timezone REAL NOT NULL,
            fajrCorr REAL NOT NULL,
            sunriseCorr REAL NOT NULL,
            dhuhurCorr REAL NOT NULL,
            asrCorr REAL NOT NULL,
            magribCorr REAL NOT NULL,
            ishaCorr REAL NOT NULL,
            isDefault INTEGER NOT NULL DEFAULT 0
          )
        ''');

        await db.execute('''
          CREATE TABLE app_settings (
            id INTEGER PRIMARY KEY CHECK (id = 1),
            default_place_id INTEGER
          )
        ''');
      },
    ),
  );

  await insertDefaultLocations(db);

  return db;
}



Future<void> setDefaultPlace(int placeId) async {
  final db = await database;

  await db.insert(
    'app_settings',
    {
      'id': 1,
      'default_place_id': placeId,
    },
    conflictAlgorithm: ConflictAlgorithm.replace,
  );
}

Future<int?> getDefaultPlaceId() async {
  final db = await database;

  final result = await db.query(
    'app_settings',
    columns: ['default_place_id'],
    where: 'id = ?',
    whereArgs: [1],
  );

  if (result.isEmpty) {
    return null;
  }

  return result.first['default_place_id'] as int?;
}

// insert method
  Future<int> insertPlace(Location place) async{
    final db = await database;
    return await db.insert('locations', place.toMap());
  }
// --------------------------------------------------

// Read method or get method (all)
  Future<List<Location>> getPlaces() async{
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('locations');
    return maps.map((e) => Location.fromMap(e)).toList();
  }
// -----------------------------------------------

// save pre-defined locations
Future<void> insertDefaultLocations(Database db) async {

  Batch batch = db.batch();

  for (var place in defaultLocations) {
    batch.insert(
      'locations',
      place, // place is already of map type you don't need toMap conversion
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }
  await batch.commit(noResult: true);
} 
// ---------------------------------

// Delete new
Future<int> deletePlace(int id) async {
  final db = await database;

  return await db.transaction((txn) async {

    final result = await txn.delete(
      'locations',
      where: 'id = ?',
      whereArgs: [id],
    );

    // Clear default if the deleted location was the default
    await txn.update(
      'app_settings',
      {'default_place_id': null},
      where: 'id = ? AND default_place_id = ?',
      whereArgs: [1, id],
    );

    return result;
  });
}


// Close database
  Future close() async {
    final db = await database;
    db.close();
  }
// Modify or update a location
Future<int> updatePlace(Location place) async {
  final db = await database;

  return await db.update(
    'locations',
    {
      'name': place.name,
      'latitude': place.latitude,
      'longitude': place.longitude,
      'timezone': place.timezone,
      'fajrCorr': place.fajrCorr,
      'sunriseCorr': place.sunriseCorr,
      'dhuhurCorr': place.dhuhurCorr,
      'asrCorr': place.asrCorr,
      'magribCorr': place.magribCorr,
      'ishaCorr': place.ishaCorr,
    },
    where: 'id = ?',
    whereArgs: [place.id],
  );
}

} // end of DatabaseHelper class
