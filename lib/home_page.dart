import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:resume_modifier/ApiService.dart';
import 'package:resume_modifier/modifications.dart';
import 'package:resume_modifier/resume.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double _sliderValue = 16;
  Color _fontColor = Colors.black;
  Color _bgColor = Colors.white;
  late Future<Resume?> fetch;

  @override
  void initState() {
    super.initState();
    fetch = ApiService().fetchResume();
  }

  Future<Color?> _pickColor(Color currentColor, String title) async {
    return await showDialog<Color>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: BlockPicker(
            pickerColor: currentColor,
            onColorChanged: (color) => Navigator.of(context).pop(color),
          ),
        ),
      ),
    );
  }

  Widget _buildBulletList(List<String> items) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("• ", style: TextStyle(fontSize: _sliderValue, color: _fontColor)),
            Expanded(
              child: Text(items[index], style: TextStyle(fontSize: _sliderValue, color: _fontColor)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResumeSection(Resume resume) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(resume.name ?? "Name not available", style: _textStyle()),
          Text(resume.email ?? "Email not available", style: _textStyle()),
          Text(resume.address ?? "Address not available", style: _textStyle()),
          SizedBox(height: 10),
          Text(resume.summary ?? "", style: _textStyle()),

          SizedBox(height: 20),
          Text("Skills:", style: _boldStyle()),
          SizedBox(height: 100, child: _buildBulletList(resume.skills ?? [])),

          SizedBox(height: 20),
          Text("Projects:", style: _boldStyle()),
          ListView.builder(
            itemCount: resume.projects?.length ?? 0,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final project = resume.projects![index];
              return ListTile(
                title: Text(project.title ?? "", style: _boldStyle()),
                subtitle: Text(project.description ?? "", style: _textStyle()),
              );
            },
          ),
        ],
      ),
    );
  }

  TextStyle _textStyle() => TextStyle(fontSize: _sliderValue, color: _fontColor);
  TextStyle _boldStyle() => TextStyle(fontSize: _sliderValue, fontWeight: FontWeight.bold, color: _fontColor);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Resume Modifier"), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                color: _bgColor,
                child: FutureBuilder<Resume?>(
                  future: fetch,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text("Error: ${snapshot.error}"));
                    } else if (snapshot.hasData) {
                      return _buildResumeSection(snapshot.data!);
                    } else {
                      return const Center(child: Text("No data found."));
                    }
                  },
                ),
              ),
            ),
          ),
          _buildCustomizationBar(),
        ],
      ),
    );
  }

  Widget _buildCustomizationBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Slider(
            value: _sliderValue,
            min: 10,
            max: 40,
            label: "Font Size",
            onChanged: (value) => setState(() => _sliderValue = value),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              OutlinedButton.icon(
                onPressed: () async {
                  final picked = await _pickColor(_fontColor, "Pick Font Color");
                  if (picked != null) setState(() => _fontColor = picked);
                },
                icon: const Icon(Icons.format_color_text),
                label: const Text("Font Color"),
              ),
              OutlinedButton.icon(
                onPressed: () async {
                  final picked = await _pickColor(_bgColor, "Pick Background Color");
                  if (picked != null) setState(() => _bgColor = picked);
                },
                icon: const Icon(Icons.format_paint),
                label: const Text("Background Color"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
