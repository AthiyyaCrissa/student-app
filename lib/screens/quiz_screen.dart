import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // Tipe data List & Map (materi Dart)
  final List<Map<String, dynamic>> _soal = [
    {
      'pertanyaan': 'Apa kepanjangan dari OOP?',
      'pilihan': [
        'Object Oriented Programming',
        'Object Oriented Process',
        'Open Oriented Programming',
        'None of the above',
      ],
      'jawaban': 0,
    },
    {
      'pertanyaan': 'Widget yang tidak bisa berubah state-nya disebut?',
      'pilihan': [
        'StatefulWidget',
        'StatelessWidget',
        'DynamicWidget',
        'ChangeWidget',
      ],
      'jawaban': 1,
    },
    {
      'pertanyaan': 'Keyword untuk pewarisan class di Dart adalah?',
      'pilihan': [
        'implement',
        'with',
        'extends',
        'inherit',
      ],
      'jawaban': 2,
    },
    {
      'pertanyaan': 'Keyword untuk menggunakan Mixin di Dart adalah?',
      'pilihan': [
        'extends',
        'with',
        'implements',
        'mixin',
      ],
      'jawaban': 1,
    },
    {
      'pertanyaan': 'Fungsi setState() digunakan untuk?',
      'pilihan': [
        'Membuat widget baru',
        'Menghapus widget',
        'Memperbarui tampilan UI',
        'Navigasi antar halaman',
      ],
      'jawaban': 2,
    },
  ];

  int _soalIndex = 0;
  int _skor = 0;
  int? _pilihanDipilih;
  bool _sudahJawab = false;
  bool _selesai = false;

  void _jawab(int index) {
    if (_sudahJawab) return;

    setState(() {
      _pilihanDipilih = index;
      _sudahJawab = true;
      if (index == _soal[_soalIndex]['jawaban']) {
        _skor++;
      }
    });
  }

  void _soalBerikutnya() {
    setState(() {
      if (_soalIndex < _soal.length - 1) {
        _soalIndex++;
        _pilihanDipilih = null;
        _sudahJawab = false;
      } else {
        _selesai = true;
      }
    });
  }

  void _ulangi() {
    setState(() {
      _soalIndex = 0;
      _skor = 0;
      _pilihanDipilih = null;
      _sudahJawab = false;
      _selesai = false;
    });
  }

  Color _warnaPilihan(int index) {
    if (!_sudahJawab) return Colors.white;
    if (index == _soal[_soalIndex]['jawaban']) return Colors.green.shade100;
    if (index == _pilihanDipilih) return Colors.red.shade100;
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: _selesai ? _buildHasilQuiz() : _buildSoal(),
    );
  }

  Widget _buildSoal() {
    final soal = _soal[_soalIndex];
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Progress
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Soal ${_soalIndex + 1} dari ${_soal.length}',
                style: const TextStyle(color: Colors.grey),
              ),
              Text(
                'Skor: $_skor',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: (_soalIndex + 1) / _soal.length,
            backgroundColor: Colors.grey.shade200,
            color: Colors.indigo,
          ),
          const SizedBox(height: 32),
          // Pertanyaan
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              soal['pertanyaan'],
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Pilihan jawaban
          ...List.generate(
            (soal['pilihan'] as List).length,
            (index) => GestureDetector(
              onTap: () => _jawab(index),
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _warnaPilihan(index),
                  border: Border.all(color: Colors.indigo.shade200),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  soal['pilihan'][index],
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ),
          const Spacer(),
          if (_sudahJawab)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _soalBerikutnya,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  _soalIndex < _soal.length - 1 ? 'Soal Berikutnya' : 'Lihat Hasil',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHasilQuiz() {
    final persentase = (_skor / _soal.length * 100).toInt();
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              persentase >= 60 ? Icons.emoji_events : Icons.sentiment_dissatisfied,
              size: 80,
              color: persentase >= 60 ? Colors.amber : Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              persentase >= 60 ? 'Selamat!' : 'Coba Lagi!',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Skor kamu: $_skor / ${_soal.length}',
              style: const TextStyle(fontSize: 20),
            ),
            Text(
              '$persentase%',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: persentase >= 60 ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _ulangi,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Ulangi Quiz', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}