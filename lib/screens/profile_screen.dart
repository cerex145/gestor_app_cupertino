import 'package:flutter/cupertino.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF101828),
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Mi Perfil'),
        backgroundColor: Color(0xCC101828),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 8),
            const _ProfileHeader(),
            const SizedBox(height: 26),
            const _SectionTitle('Informacion personal'),
            const SizedBox(height: 10),
            const _InfoGroup(
              rows: [
                _InfoRow(
                  icon: CupertinoIcons.person_fill,
                  label: 'Nombre',
                  value: 'Admin',
                  color: CupertinoColors.activeBlue,
                ),
                _InfoRow(
                  icon: CupertinoIcons.person,
                  label: 'Apellido',
                  value: 'Usuario',
                  color: CupertinoColors.activeBlue,
                ),
                _InfoRow(
                  icon: CupertinoIcons.calendar,
                  label: 'Fecha de nacimiento',
                  value: '01/01/1990',
                  color: CupertinoColors.systemPurple,
                ),
                _InfoRow(
                  icon: CupertinoIcons.person_crop_circle_badge_checkmark,
                  label: 'Genero',
                  value: 'Masculino',
                  color: CupertinoColors.systemPurple,
                ),
              ],
            ),
            const SizedBox(height: 22),
            const _SectionTitle('Informacion de contacto'),
            const SizedBox(height: 10),
            const _InfoGroup(
              rows: [
                _InfoRow(
                  icon: CupertinoIcons.mail_solid,
                  label: 'Correo',
                  value: 'admin@gestorapp.com',
                  color: CupertinoColors.activeGreen,
                ),
                _InfoRow(
                  icon: CupertinoIcons.phone_fill,
                  label: 'Telefono',
                  value: '+51 999 888 777',
                  color: CupertinoColors.activeGreen,
                ),
                _InfoRow(
                  icon: CupertinoIcons.location_solid,
                  label: 'Ciudad',
                  value: 'Lima, Peru',
                  color: CupertinoColors.activeGreen,
                ),
              ],
            ),
            const SizedBox(height: 22),
            const _SectionTitle('Cuenta'),
            const SizedBox(height: 10),
            const _InfoGroup(
              rows: [
                _InfoRow(
                  icon: CupertinoIcons.number,
                  label: 'ID de usuario',
                  value: '#USR-00001',
                  color: CupertinoColors.systemOrange,
                ),
                _InfoRow(
                  icon: CupertinoIcons.clock_fill,
                  label: 'Miembro desde',
                  value: 'Enero 2024',
                  color: CupertinoColors.systemOrange,
                ),
                _InfoRow(
                  icon: CupertinoIcons.shield_fill,
                  label: 'Rol',
                  value: 'Administrador',
                  color: CupertinoColors.systemOrange,
                ),
              ],
            ),
            const SizedBox(height: 28),
            CupertinoButton(
              color: CupertinoColors.activeBlue,
              borderRadius: BorderRadius.circular(14),
              onPressed: () {},
              child: const Text('Editar perfil'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                gradient: const LinearGradient(
                  colors: [Color(0xFF0A84FF), Color(0xFFBF5AF2)],
                ),
              ),
              child: const Icon(
                CupertinoIcons.person_fill,
                color: CupertinoColors.white,
                size: 58,
              ),
            ),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: CupertinoColors.activeGreen,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: const Color(0xFF101828), width: 3),
              ),
              child: const Icon(
                CupertinoIcons.check_mark,
                color: CupertinoColors.white,
                size: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Admin Usuario',
          style: TextStyle(
            color: CupertinoColors.white,
            fontSize: 25,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'Administrador del Sistema',
          style: TextStyle(
            color: CupertinoColors.systemGrey,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

class _InfoGroup extends StatelessWidget {
  const _InfoGroup({required this.rows});

  final List<_InfoRow> rows;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: CupertinoColors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: CupertinoColors.white.withValues(alpha: 0.10),
        ),
      ),
      child: Column(
        children: [
          for (var index = 0; index < rows.length; index++) ...[
            rows[index],
            if (index < rows.length - 1)
              Container(
                margin: const EdgeInsets.only(left: 68),
                height: 1,
                color: CupertinoColors.white.withValues(alpha: 0.08),
              ),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: CupertinoColors.systemGrey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    color: CupertinoColors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        color: CupertinoColors.systemGrey,
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.8,
      ),
    );
  }
}
