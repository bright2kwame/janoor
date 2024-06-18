import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jaanor/api/auth/auth_call.dart';
import 'package:jaanor/common/app_resources.dart';
import 'package:jaanor/model/user_item.dart';
import 'package:jaanor/model/user_item_provider.dart';
import 'package:jaanor/persistence/shared_preference_module.dart';
import 'package:jaanor/ui/common/custom_app_bar.dart';
import 'package:location_picker_flutter_map/location_picker_flutter_map.dart';

class LocationPickerPage extends StatefulWidget {
  final Function(PickedData data) locationData;
  const LocationPickerPage({Key? key, required this.locationData})
      : super(key: key);

  @override
  State<LocationPickerPage> createState() => _LocationPickerPageState();
}

class _LocationPickerPageState extends State<LocationPickerPage> {
  final AuthCall authCall = GetIt.instance.get<AuthCall>();
  final UserItemProvider userItemProvider =
      GetIt.instance.get<UserItemProvider>();
  final SharedPreferenceModule preferenceModule =
      GetIt.instance.get<SharedPreferenceModule>();
  late UserItem? userItem;
  bool isLoading = false;

  @override
  void initState() {
    userItem = null;
    userItemProvider.list().then((value) {
      setState(() {
        userItem = value.first;
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _uiReady(context));
    super.initState();
  }

  void _uiReady(BuildContext buildContext) {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.subBar(
        leadingAction: () {
          Navigator.of(context).pop();
        },
        title: "Delivery Address",
      ),
      body: _parentView(),
    );
  }

  Widget _parentView() {
    return FlutterLocationPicker(
        initPosition: const LatLong(5.5593, 0.1974),
        selectLocationButtonStyle: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0),
            ),
            backgroundColor: AppResourses.appColors.primaryColor),
        selectedLocationButtonTextstyle:
            GoogleFonts.montserrat(fontSize: 18, color: Colors.white),
        selectLocationButtonText: 'Select Location',
        selectLocationButtonLeadingIcon: const Icon(
          Icons.check,
          color: Colors.white,
        ),
        searchBarHintColor: Colors.grey,
        searchBarTextColor: Colors.black,
        initZoom: 11,
        mapLanguage: 'en',
        minZoomLevel: 5,
        maxZoomLevel: 16,
        trackMyPosition: true,
        onError: (e) => print(e),
        onPicked: (pickedData) {
          widget.locationData(pickedData);
          Navigator.of(context).pop();
        },
        onChanged: (pickedData) {
          //print("Changed: " + pickedData.latLong.latitude.toString());
        });
  }
}
