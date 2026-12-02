import 'dart:html';
import 'dart:convert';

// ===============================
// Doctor Class
// ===============================

class Doctor {
  String _id;
  String _name;
  String _specialty;
  String _clinic;
  String _image;

  Doctor(this._id, this._name, this._specialty,
      this._clinic, this._image);

  String get id => _id;
  String get name => _name;
  String get specialty => _specialty;
  String get clinic => _clinic;
  String get image => _image;

  set name(String value) => _name = value;
  set specialty(String value) => _specialty = value;
  set clinic(String value) => _clinic = value;
}

// ===============================
// Patient Class
// ===============================

class Patient {
  String _id;
  String _name;
  int _age;
  String _phone;
  String _doctorId;

  Patient(this._id, this._name, this._age,
      this._phone, this._doctorId);

  String get id => _id;
  String get name => _name;
  int get age => _age;
  String get phone => _phone;
  String get doctorId => _doctorId;

  set name(String value) => _name = value;
  set age(int value) => _age = value;
  set phone(String value) => _phone = value;
  set doctorId(String value) => _doctorId = value;
}

// ===============================
// Hospital Class
// ===============================

class Hospital {
  String _hospitalName;
  List<Doctor> _doctors = [];
  List<Patient> _patients = [];

  Hospital(this._hospitalName);

  String get hospitalName => _hospitalName;
  List<Doctor> get doctors => _doctors;
  List<Patient> get patients => _patients;

  void addDoctor(Doctor doctor) {
    _doctors.add(doctor);
    saveData();
  }

  void editDoctor(String id, String name,
      String specialty, String clinic) {
    for (var doctor in _doctors) {
      if (doctor.id == id) {
        doctor.name = name;
        doctor.specialty = specialty;
        doctor.clinic = clinic;
        saveData();
        return;
      }
    }
  }

  bool deleteDoctor(String id) {
    if (_patients.any((patient) => patient.doctorId == id)) {
      return false;
    }

    _doctors.removeWhere((doctor) => doctor.id == id);
    saveData();
    return true;
  }

  void addPatient(Patient patient) {
    _patients.add(patient);
    saveData();
  }

  void editPatient(String id, String name,
      int age, String phone, String doctorId) {
    for (var patient in _patients) {
      if (patient.id == id) {
        patient.name = name;
        patient.age = age;
        patient.phone = phone;
        patient.doctorId = doctorId;
        saveData();
        return;
      }
    }
  }

  void deletePatient(String id) {
    _patients.removeWhere((patient) => patient.id == id);
    saveData();
  }

  int getPatientCount(String doctorId) {
    return _patients
        .where((patient) => patient.doctorId == doctorId)
        .length;
  }

  void saveData() {
    window.localStorage['hospital_doctors'] =
        jsonEncode(_doctors.map((d) => {
          'id': d.id,
          'name': d.name,
          'specialty': d.specialty,
          'clinic': d.clinic,
          'image': d.image
        }).toList());

    window.localStorage['hospital_patients'] =
        jsonEncode(_patients.map((p) => {
          'id': p.id,
          'name': p.name,
          'age': p.age,
          'phone': p.phone,
          'doctorId': p.doctorId
        }).toList());
  }

  void loadData() {
    try {
      final doctorsData =
          window.localStorage['hospital_doctors'];

      final patientsData =
          window.localStorage['hospital_patients'];

      if (doctorsData != null) {
        final List data = jsonDecode(doctorsData);

        _doctors = data.map((item) => Doctor(
          item['id'],
          item['name'],
          item['specialty'],
          item['clinic'],
          item['image']
        )).toList();
      }

      if (patient…