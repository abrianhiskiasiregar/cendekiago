import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen>
    with SingleTickerProviderStateMixin {
  int _currentQuestion = 0;
  int? _selectedAnswer;
  int _score = 0;
  bool _answered = false;
  late AnimationController _resultController;
  late Animation<double> _resultAnim;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'Nilai dari ∫(2x + 4)³ dx adalah...',
      'options': [
        'A. (2x+4)⁴/8 + C',
        'B. 3(2x+4)² + C',
        'C. (2x+4)⁴/4 + C',
        'D. (2x+4)³ + C',
      ],
      'correct': 0,
    },
    {
      'question': 'Turunan dari f(x) = x³ + 2x² - 5 adalah...',
      'options': [
        'A. 3x² + 4x',
        'B. 3x² + 4x - 5',
        'C. x² + 4x',
        'D. 3x³ + 4x',
      ],
      'correct': 0,
    },
    {
      'question': 'Jika f(x) = sin(2x), maka f\'(x) = ...',
      'options': [
        'A. cos(2x)',
        'B. -cos(2x)',
        'C. 2cos(2x)',
        'D. -2cos(2x)',
      ],
      'correct': 2,
    },
  ];

  int _timeLeft = 45;

  @override
  void initState() {
    super.initState();
    _resultController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _resultAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _resultController, curve: Curves.elasticOut),
    );
    _startTimer();
  }

  void _startTimer() async {
    while (_timeLeft > 0 && mounted) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted && !_answered) {
        setState(() => _timeLeft--);
      }
    }
  }

  @override
  void dispose() {
    _resultController.dispose();
    super.dispose();
  }

  void _selectAnswer(int index) {
    if (_answered) return;
    final isCorrect =
        index == _questions[_currentQuestion]['correct'] as int;
    setState(() {
      _selectedAnswer = index;
      _answered = true;
      if (isCorrect) _score++;
    });
    _resultController.forward();
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted && _currentQuestion < _questions.length - 1) {
        setState(() {
          _currentQuestion++;
          _selectedAnswer = null;
          _answered = false;
          _timeLeft = 45;
        });
        _resultController.reset();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_currentQuestion];
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.bgGradient),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildProgressBar(),
                    const SizedBox(height: 24),
                    _buildQuestionCard(q['question'] as String),
                    const SizedBox(height: 20),
                    ...(q['options'] as List<String>)
                        .asMap()
                        .entries
                        .map((e) => _buildOption(e.key, e.value,
                            q['correct'] as int)),
                    const Spacer(),
                    _buildScoreRow(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          Text('Interactive Quiz',
              style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _timeLeft < 10
                  ? AppColors.danger.withOpacity(0.2)
                  : AppColors.warning.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: _timeLeft < 10
                      ? AppColors.danger.withOpacity(0.5)
                      : AppColors.warning.withOpacity(0.5)),
            ),
            child: Row(
              children: [
                Icon(Icons.timer_rounded,
                    color: _timeLeft < 10
                        ? AppColors.danger
                        : AppColors.warning,
                    size: 14),
                const SizedBox(width: 4),
                Text('${_timeLeft}s',
                    style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _timeLeft < 10
                            ? AppColors.danger
                            : AppColors.warning)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
                'Soal ${_currentQuestion + 1}/${_questions.length}',
                style: GoogleFonts.poppins(
                    fontSize: 13, color: AppColors.textSecondary)),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.accentPurple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.star_rounded,
                      color: AppColors.accentPurple, size: 14),
                  const SizedBox(width: 4),
                  Text('$_score pts',
                      style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: AppColors.accentPurple,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: (_currentQuestion + 1) / _questions.length,
            backgroundColor: AppColors.divider,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.neonCyan),
            minHeight: 6,
          ),
        ),
      ],
    );
  }

  Widget _buildQuestionCard(String question) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.neonCyan.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonCyan.withOpacity(0.05),
            blurRadius: 20,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.calculate_rounded,
                  color: AppColors.neonCyan, size: 18),
              const SizedBox(width: 8),
              Text('Matematika Integral',
                  style: GoogleFonts.poppins(
                      fontSize: 12, color: AppColors.neonCyan)),
            ],
          ),
          const SizedBox(height: 12),
          Text(question,
              style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.5)),
        ],
      ),
    );
  }

  Widget _buildOption(int index, String option, int correct) {
    Color bgColor = AppColors.cardBg;
    Color borderColor = AppColors.divider;
    Color textColor = Colors.white;
    Widget? trailing;

    if (_answered) {
      if (index == correct) {
        bgColor = AppColors.neonGreen.withOpacity(0.15);
        borderColor = AppColors.neonGreen;
        trailing = const Icon(Icons.check_circle_rounded,
            color: AppColors.neonGreen, size: 20);
      } else if (index == _selectedAnswer && index != correct) {
        bgColor = AppColors.danger.withOpacity(0.15);
        borderColor = AppColors.danger;
        textColor = AppColors.danger;
        trailing = const Icon(Icons.cancel_rounded,
            color: AppColors.danger, size: 20);
      }
    } else if (_selectedAnswer == index) {
      bgColor = AppColors.neonBlue.withOpacity(0.2);
      borderColor = AppColors.neonBlue;
    }

    return GestureDetector(
      onTap: () => _selectAnswer(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(option,
                  style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: textColor,
                      fontWeight: FontWeight.w500)),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }

  Widget _buildScoreRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.emoji_events_rounded,
            color: AppColors.warning, size: 20),
        const SizedBox(width: 8),
        Text('Skor: $_score / ${_questions.length} benar',
            style: GoogleFonts.poppins(
                fontSize: 14,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500)),
      ],
    );
  }
}
