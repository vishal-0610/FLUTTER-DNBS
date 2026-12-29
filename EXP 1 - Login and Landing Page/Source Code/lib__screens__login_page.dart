import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../services/app_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
    required this.controller,
    required this.onLogin,
  });

  final AppController controller;
  final VoidCallback onLogin;
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  late final AnimationController _ambient = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 12),
  )..repeat(reverse: true);
  bool _hidePassword = true;
  bool _remember = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _ambient.dispose();
    super.dispose();
  }

  void _login() {
    if (_form.currentState!.validate()) {
      widget.controller.signIn(_email.text.trim());
      widget.onLogin();
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppTheme.navy,
        body: LayoutBuilder(builder: (context, constraints) {
          final width = constraints.maxWidth;
          if (width < 760) return _mobileLayout(constraints);
          final tablet = width < 1080;
          return Row(children: [
            Expanded(
                flex: tablet ? 9 : 11, child: _brandPanel(compact: tablet)),
            Expanded(flex: tablet ? 11 : 9, child: _formPanel(compact: tablet)),
          ]);
        }),
      );

  Widget _brandPanel({required bool compact}) => AnimatedBuilder(
        animation: _ambient,
        builder: (context, child) => Container(
          clipBehavior: Clip.hardEdge,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF07162F), Color(0xFF102C57), Color(0xFF174486)],
              stops: [0, .58, 1],
            ),
          ),
          child: Stack(fit: StackFit.expand, children: [
            CustomPaint(painter: _CampusPatternPainter()),
            Positioned(
              top: -115 + (_ambient.value * 20),
              right: -155,
              child: _GlowDisc(size: compact ? 390 : 510, opacity: .12),
            ),
            Positioned(
              bottom: -230 - (_ambient.value * 20),
              left: -210,
              child: _GlowDisc(size: compact ? 430 : 560, opacity: .10),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                  compact ? 34 : 62, compact ? 32 : 48, compact ? 34 : 58, 32),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _brandIdentity(compact: compact),
                    const Spacer(),
                    _heroCopy(compact: compact),
                    SizedBox(height: compact ? 26 : 38),
                    _campusHighlights(compact: compact),
                    const Spacer(),
                    Row(children: [
                      Container(
                          width: 26,
                          height: 2,
                          decoration: BoxDecoration(
                              color: AppTheme.gold,
                              borderRadius: BorderRadius.circular(2))),
                      const SizedBox(width: 10),
                      const Text('A connected campus starts here',
                          style: TextStyle(
                              color: Color(0xFFB9C9DF),
                              fontSize: 11,
                              letterSpacing: .5)),
                    ]),
                  ]),
            ),
          ]),
        ),
      );

  Widget _brandIdentity({required bool compact}) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: compact ? 86 : 94,
            height: compact ? 100 : 110,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(17),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withValues(alpha: .17),
                    blurRadius: 28,
                    offset: const Offset(0, 12)),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/images/college_logo.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: compact ? 13 : 16),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('HINDUSTAN INSTITUTE',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: compact ? 14 : 17,
                    fontWeight: FontWeight.w800,
                    letterSpacing: compact ? 1 : 1.4)),
            const SizedBox(height: 4),
            Text('OF TECHNOLOGY',
                style: TextStyle(
                    color: const Color(0xFFD7B46A),
                    fontSize: compact ? 10 : 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: compact ? 2.3 : 3)),
          ]),
        ],
      );

  Widget _heroCopy({required bool compact}) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withValues(alpha: .14)),
            ),
            child: const Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.auto_awesome_rounded, color: AppTheme.gold, size: 14),
              SizedBox(width: 7),
              Text('CAMPUS • CONNECTED',
                  style: TextStyle(
                      color: Color(0xFFDCE6F4),
                      fontSize: 9,
                      letterSpacing: 1.45,
                      fontWeight: FontWeight.w700)),
            ]),
          ),
          SizedBox(height: compact ? 19 : 25),
          Text('Every campus\nupdate, in sync.',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: compact ? 34 : 47,
                  height: 1.08,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1.6)),
          SizedBox(height: compact ? 14 : 19),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Text('DIGITAL NOTICE BOARD MANAGEMENT SYSTEM',
                style: TextStyle(
                    color: const Color(0xFFE8C776),
                    fontSize: compact ? 10 : 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: compact ? 1.4 : 2)),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Text('Connecting Campus Through Digital Communication',
                style: TextStyle(
                    color: const Color(0xFFD1DCEB),
                    fontSize: compact ? 13 : 15,
                    height: 1.55)),
          ),
        ],
      );

  Widget _campusHighlights({required bool compact}) => Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          _Highlight(
              icon: Icons.campaign_outlined,
              label: 'Campus-wide updates',
              compact: compact),
          _Highlight(
              icon: Icons.calendar_month_outlined,
              label: 'Timely announcements',
              compact: compact),
        ],
      );

  Widget _formPanel({required bool compact}) => Container(
        color: const Color(0xFFF4F7FC),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
                horizontal: compact ? 35 : 62, vertical: 30),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: _loginCard(compact: compact),
            ),
          ),
        ),
      );

  Widget _mobileLayout(BoxConstraints constraints) => Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0A1C39), Color(0xFF173D72)]),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
            child: Column(children: [
              _mobileBrandHeader(),
              const SizedBox(height: 22),
              _loginCard(compact: true, mobile: true),
              const SizedBox(height: 18),
              const Text('Hindustan Institute of Technology',
                  style: TextStyle(
                      color: Color(0xFFCFD9E8),
                      fontSize: 11,
                      letterSpacing: .4)),
            ]),
          ),
        ),
      );

  Widget _mobileBrandHeader() => Column(children: [
        Container(
          width: 94,
          height: 108,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withValues(alpha: .18),
                    blurRadius: 25,
                    offset: const Offset(0, 10))
              ]),
          child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/images/college_logo.png',
                  fit: BoxFit.contain)),
        ),
        const SizedBox(height: 13),
        const Text('HINDUSTAN INSTITUTE OF TECHNOLOGY',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w800,
                letterSpacing: 1)),
        const SizedBox(height: 6),
        const Text('DIGITAL NOTICE BOARD MANAGEMENT SYSTEM',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Color(0xFFE6C36D),
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: .9)),
      ]);

  Widget _loginCard({required bool compact, bool mobile = false}) => Container(
        padding: EdgeInsets.all(compact ? 23 : 34),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: mobile ? .98 : .95),
          borderRadius: BorderRadius.circular(compact ? 22 : 26),
          border: Border.all(color: Colors.white.withValues(alpha: .8)),
          boxShadow: [
            BoxShadow(
                color: const Color(0xFF18355C)
                    .withValues(alpha: mobile ? .22 : .11),
                blurRadius: mobile ? 32 : 55,
                offset: const Offset(0, 20)),
          ],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                  color: const Color(0xFFEAF0FA),
                  borderRadius: BorderRadius.circular(13)),
              child: const Icon(Icons.admin_panel_settings_outlined,
                  color: AppTheme.royal, size: 22),
            ),
            const SizedBox(width: 12),
            const Text('ADMINISTRATOR PORTAL',
                style: TextStyle(
                    color: AppTheme.royal,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.35)),
          ]),
          const SizedBox(height: 24),
          Text('Admin Login',
              style: TextStyle(
                  color: AppTheme.ink,
                  fontSize: compact ? 25 : 29,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -.5)),
          const SizedBox(height: 8),
          const Text('Welcome back. Sign in to manage campus notices.',
              style: TextStyle(
                  color: AppTheme.muted, fontSize: 12.5, height: 1.55)),
          const SizedBox(height: 25),
          _loginForm(compact: compact),
          const SizedBox(height: 19),
          _demoNote(compact: compact),
        ]),
      );

  Widget _loginForm({required bool compact}) => Form(
        key: _form,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const _FieldLabel('Email address'),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            decoration: const InputDecoration(
                hintText: 'you@college.edu',
                prefixIcon: Icon(Icons.alternate_email_rounded, size: 19)),
            validator: (value) {
              final email = value?.trim() ?? '';
              if (email.isEmpty) return 'Please enter your email address.';
              if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
                return 'Enter a valid email address.';
              }
              return null;
            },
          ),
          const SizedBox(height: 17),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const _FieldLabel('Password'),
            TextButton(
              style: TextButton.styleFrom(
                  padding: const EdgeInsets.only(bottom: 8),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap),
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text(
                        'Password recovery is not available in this prototype.')),
              ),
              child: const Text('Forgot password?',
                  style: TextStyle(
                      color: AppTheme.royal,
                      fontSize: 11,
                      fontWeight: FontWeight.w600)),
            ),
          ]),
          TextFormField(
            controller: _password,
            obscureText: _hidePassword,
            decoration: InputDecoration(
              hintText: 'Enter your password',
              prefixIcon: const Icon(Icons.lock_outline_rounded, size: 19),
              suffixIcon: IconButton(
                tooltip: _hidePassword ? 'Show password' : 'Hide password',
                onPressed: () => setState(() => _hidePassword = !_hidePassword),
                icon: Icon(_hidePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined),
              ),
            ),
            validator: (value) => value == null || value.length < 6
                ? 'Password must be at least 6 characters.'
                : null,
          ),
          const SizedBox(height: 5),
          Material(
            color: Colors.transparent,
            child: CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _remember,
              onChanged: (value) => setState(() => _remember = value ?? false),
              controlAffinity: ListTileControlAffinity.leading,
              dense: true,
              visualDensity: const VisualDensity(horizontal: -4, vertical: -3),
              activeColor: AppTheme.royal,
              title: const Text('Remember me',
                  style: TextStyle(color: AppTheme.muted, fontSize: 11.5)),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: compact ? 49 : 52,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(11),
                gradient: const LinearGradient(
                    colors: [Color(0xFF255FC2), Color(0xFF143C80)]),
                boxShadow: [
                  BoxShadow(
                      color: AppTheme.royal.withValues(alpha: .25),
                      blurRadius: 18,
                      offset: const Offset(0, 8))
                ],
              ),
              child: FilledButton(
                onPressed: _login,
                style: FilledButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11))),
                child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Sign in to your dashboard',
                          style: TextStyle(
                              fontSize: 12.5, fontWeight: FontWeight.w700)),
                      SizedBox(width: 9),
                      Icon(Icons.arrow_forward_rounded, size: 17),
                    ]),
              ),
            ),
          ),
        ]),
      );

  Widget _demoNote({required bool compact}) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: const Color(0xFFF6F8FC),
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: const Color(0xFFE7ECF4)),
        ),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.info_outline_rounded,
              size: 16, color: AppTheme.royal),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
                'DEMO ACCESS  ·  Any valid email + password (6+ characters). No real authentication.',
                style: TextStyle(
                    color: AppTheme.muted,
                    fontSize: compact ? 10 : 10.5,
                    height: 1.45)),
          ),
        ]),
      );
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(label,
            style: const TextStyle(
                color: AppTheme.ink,
                fontSize: 11.5,
                fontWeight: FontWeight.w700)),
      );
}

class _Highlight extends StatelessWidget {
  const _Highlight(
      {required this.icon, required this.label, required this.compact});
  final IconData icon;
  final String label;
  final bool compact;
  @override
  Widget build(BuildContext context) => Container(
        padding: EdgeInsets.symmetric(
            horizontal: compact ? 11 : 14, vertical: compact ? 10 : 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .075),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: .13)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 17, color: AppTheme.gold),
          const SizedBox(width: 8),
          Text(label,
              style: TextStyle(
                  color: const Color(0xFFE3EAF4),
                  fontSize: compact ? 10 : 11,
                  fontWeight: FontWeight.w500)),
        ]),
      );
}

class _GlowDisc extends StatelessWidget {
  const _GlowDisc({required this.size, required this.opacity});
  final double size;
  final double opacity;
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [
            const Color(0xFF7EA9F5).withValues(alpha: opacity),
            const Color(0xFF7EA9F5).withValues(alpha: 0),
          ]),
        ),
      );
}

class _CampusPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = Colors.white.withValues(alpha: .045)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final gold = Paint()
      ..color = AppTheme.gold.withValues(alpha: .22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    for (var i = 0; i < 7; i++) {
      final path = Path()
        ..moveTo(size.width * (.50 + i * .04), -20)
        ..cubicTo(
            size.width * (.33 + i * .07),
            size.height * .28,
            size.width * (.8 - i * .04),
            size.height * .50,
            size.width + 30,
            size.height * (.24 + i * .08));
      canvas.drawPath(path, line);
    }

    final center = Offset(size.width * .82, size.height * .73);
    for (var i = 0; i < 4; i++) {
      canvas.drawCircle(center, 32 + i * 22, gold);
    }

    final points = [
      Offset(size.width * .11, size.height * .68),
      Offset(size.width * .20, size.height * .79),
      Offset(size.width * .34, size.height * .70),
      Offset(size.width * .66, size.height * .34),
    ];
    final dot = Paint()..color = AppTheme.gold.withValues(alpha: .42);
    for (final point in points) {
      canvas.drawCircle(point, 2, dot);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
