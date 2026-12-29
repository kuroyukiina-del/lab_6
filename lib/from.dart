import 'package:material_ui/material_ui.dart';

class ActivityForm extends StatefulWidget {
  const ActivityForm({super.key});

  @override
  State<ActivityForm> createState() => _ActivityFormState();
}

class _ActivityFormState extends State<ActivityForm> {
  final _formKey = GlobalKey<FormState>();

  // เพิ่ม Controller อย่างน้อย 2 ฟิลด์ (เงื่อนไขเพิ่มเติมข้อ 1)
  final _nameController = TextEditingController();
  final _dateController = TextEditingController();

  String _activityName = '';
  String _description = '';
  String _location = '';
  String _email = '';

  // ตัวแปรสำหรับส่วนที่ 3 (Selection Widgets)
  String? _activityType;
  String _joinFormat = 'Onsite';
  final Map<String, bool> _skills = {
    'การทำงานเป็นทีม': false,
    'ภาวะผู้นำ': false,
    'การสื่อสาร': false,
  };
  bool _isUrgent = false;

  // ตัวแปรสำหรับส่วนที่ 4 (Date Picker)
  DateTime? _selectedDate;

  // เพิ่ม dispose() (เงื่อนไขเพิ่มเติมข้อ 2)
  @override
  void dispose() {
    _nameController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  // ฟังก์ชันเลือกวันที่ (ส่วนที่ 4)
  Future<void> _selectDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(now.year, now.month, now.day), // ห้ามเลือกย้อนหลัง
      lastDate: DateTime(now.year + 5),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text =
            '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มข้อมูลกิจกรรม')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'ชื่อกิจกรรมนิสิต',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'โปรดระบุชื่อกิจกรรม';
                  }
                  return null;
                },

                onSaved: (value) {
                  _activityName = value ?? '';
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'รายละเอียดกิจกรรม',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                  hintText: 'ระบุรายละเอียดอย่างน้อย 10 ตัวอักษร',
                ),

                validator: (value) {
                  if (value == null || value.length < 10) {
                    return 'โปรดระบุรายละเอียดกิจกรรม และมีอย่างน้อย 10 ตัวอักษร';
                  }
                  return null;
                },

                onSaved: (value) {
                  _description = value ?? '';
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'สถานที่จัดกิจกรรม',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'โปรดระบุชื่อสถานที่จัดกิจกรรม';
                  }
                  return null;
                },

                onSaved: (value) {
                  _location = value ?? '';
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'อีเมล์ผู้สมัคร',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),

                validator: (value) {
                  // กําหนดรูปแบบ Email Pattern
                  if (value == null || value.isEmpty) {
                    return 'โปรดระบุอีเมล์';
                  }
                  final emailRegExp = RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  );
                  if (!emailRegExp.hasMatch(value)) {
                    return 'โปรดระบุอีเมล์ให้ถูกต้อง';
                  }
                  return null;
                },

                onSaved: (value) {
                  _email = value ?? '';
                },
              ),
              const SizedBox(height: 15),

              TextFormField(
                obscureText: true,
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  labelText: 'รหัสผ่านนิสิต',
                  hintText: 'ระบุรหัสผ่านอย่างน้อย 8 ตัวอักษร',

                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: const Icon(Icons.visibility_off),
                  // การจัดการขอบ (Borders)
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.blue, width: 2.0),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.length < 8) {
                    return 'รหัสผ่านต้องมีความยาวอย่างน้อย 8 ตัวอักษร';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              // ---------- ส่วนที่ 3: Selection Widgets ----------
              DropdownButtonFormField<String>(
                initialValue: _activityType,
                decoration: const InputDecoration(
                  labelText: 'ประเภทกิจกรรม',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'วิชาการ', child: Text('วิชาการ')),
                  DropdownMenuItem(value: 'กีฬา', child: Text('กีฬา')),
                  DropdownMenuItem(value: 'จิตอาสา', child: Text('จิตอาสา')),
                ],
                onChanged: (value) {
                  setState(() {
                    _activityType = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'โปรดเลือกประเภทกิจกรรม';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              const Text('รูปแบบการเข้าร่วม'),
              RadioGroup<String>(
                groupValue: _joinFormat,
                onChanged: (value) {
                  setState(() {
                    if (value != null) _joinFormat = value;
                  });
                },
                child: const Column(
                  children: [
                    RadioListTile<String>(
                      title: Text('Onsite'),
                      value: 'Onsite',
                    ),
                    RadioListTile<String>(
                      title: Text('Online'),
                      value: 'Online',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              const Text('ทักษะที่ได้รับ'),
              ..._skills.keys.map((skill) {
                return CheckboxListTile(
                  title: Text(skill),
                  value: _skills[skill],
                  onChanged: (value) {
                    setState(() {
                      _skills[skill] = value ?? false;
                    });
                  },
                );
              }),

              SwitchListTile(
                title: const Text('สถานะกิจกรรมเร่งด่วน'),
                value: _isUrgent,
                onChanged: (value) {
                  setState(() {
                    _isUrgent = value;
                  });
                },
              ),

              const SizedBox(height: 15),

              // ---------- ส่วนที่ 4: Date Picker ----------
              TextFormField(
                controller: _dateController,
                readOnly: true,
                onTap: _selectDate,
                decoration: const InputDecoration(
                  labelText: 'วันที่จัดกิจกรรม',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'โปรดเลือกวันที่จัดกิจกรรม';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();

                        debugPrint('บันทึกกิจกรรม $_activityName สำเร็จ');
                        debugPrint('รายละเอียด: $_description');
                        debugPrint('สถานที่: $_location');
                        debugPrint('อีเมล์: $_email');
                        debugPrint('ประเภท: $_activityType');
                        debugPrint('รูปแบบ: $_joinFormat');
                        debugPrint(
                          'ทักษะ: ${_skills.entries.where((e) => e.value).map((e) => e.key).toList()}',
                        );
                        debugPrint('เร่งด่วน: $_isUrgent');
                        debugPrint('วันที่จัด: ${_dateController.text}');

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('บันทึกข้อมูลสำเร็จ')),
                        );
                      }
                    },

                    child: const Text('บันทึก'),
                  ),

                  const SizedBox(width: 10),

                  OutlinedButton(
                    onPressed: () {
                      _formKey.currentState!.reset();
                      _nameController.clear();
                      _dateController.clear();

                      setState(() {
                        _activityName = '';
                        _description = '';
                        _location = '';
                        _email = '';
                        _activityType = null;
                        _joinFormat = 'Onsite';
                        _skills.updateAll((key, value) => false);
                        _isUrgent = false;
                        _selectedDate = null;
                      });
                    },

                    child: const Text('ล้างข้อมูล'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}