import 'package:flutter/cupertino.dart';

import 'list_persons_screen.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import 'register_person_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _MenuAction(
        title: 'Registrar',
        subtitle: 'Nueva persona',
        icon: CupertinoIcons.person_add_solid,
        color: CupertinoColors.activeBlue,
        onTap: () => Navigator.of(context).push(
          CupertinoPageRoute<void>(
            builder: (_) => const RegisterPersonScreen(),
          ),
        ),
      ),
      _MenuAction(
        title: 'Personas',
        subtitle: 'Listado general',
        icon: CupertinoIcons.person_2_fill,
        color: CupertinoColors.activeGreen,
        onTap: () => Navigator.of(context).push(
          CupertinoPageRoute<void>(
            builder: (_) => const ListPersonsScreen(),
          ),
        ),
      ),
      _MenuAction(
        title: 'Perfil',
        subtitle: 'Mi cuenta',
        icon: CupertinoIcons.person_crop_circle_fill,
        color: CupertinoColors.systemPurple,
        onTap: () => Navigator.of(context).push(
          CupertinoPageRoute<void>(
            builder: (_) => const ProfileScreen(),
          ),
        ),
      ),
      _MenuAction(
        title: 'Salir',
        subtitle: 'Cerrar sesion',
        icon: CupertinoIcons.square_arrow_right_fill,
        color: CupertinoColors.systemRed,
        onTap: () => _confirmLogout(context),
      ),
    ];

    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF101828),
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Menu Principal'),
        backgroundColor: Color(0xCC101828),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Bienvenido',
                style: TextStyle(
                  color: CupertinoColors.systemGrey,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Admin Usuario',
                style: TextStyle(
                  color: CupertinoColors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: GridView.builder(
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.96,
                  ),
                  itemBuilder: (context, index) {
                    return _MenuTile(action: items[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void _confirmLogout(BuildContext context) {
    showCupertinoDialog<void>(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('Cerrar sesion'),
        content: const Text('Deseas salir de la aplicacion?'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushAndRemoveUntil(
                CupertinoPageRoute<void>(builder: (_) => const LoginScreen()),
                (_) => false,
              );
            },
            child: const Text('Salir'),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({required this.action});

  final _MenuAction action;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: action.onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: CupertinoColors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: CupertinoColors.white.withValues(alpha: 0.10),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: action.color.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(action.icon, color: action.color, size: 28),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    action.title,
                    style: const TextStyle(
                      color: CupertinoColors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    action.subtitle,
                    style: const TextStyle(
                      color: CupertinoColors.systemGrey,
                      fontSize: 13,
                    ),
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

class _MenuAction {
  const _MenuAction({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
}
