import 'package:flutter/cupertino.dart';

import '../models/person.dart';

class ListPersonsScreen extends StatefulWidget {
  const ListPersonsScreen({super.key});

  @override
  State<ListPersonsScreen> createState() => _ListPersonsScreenState();
}

class _ListPersonsScreenState extends State<ListPersonsScreen> {
  String _search = '';

  List<Person> get _filtered {
    final query = _search.trim().toLowerCase();
    return AppData.personas.where((person) {
      return person.nombre.toLowerCase().contains(query) ||
          person.apellido.toLowerCase().contains(query) ||
          person.dni.contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF101828),
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Lista de Personas'),
        backgroundColor: Color(0xCC101828),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
              child: CupertinoSearchTextField(
                placeholder: 'Buscar por nombre, apellido o DNI',
                onChanged: (value) => setState(() => _search = value),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${_filtered.length} persona${_filtered.length == 1 ? '' : 's'}',
                  style: const TextStyle(
                    color: CupertinoColors.systemGrey,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: _filtered.isEmpty
                  ? _EmptyState(search: _search)
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: _filtered.length,
                      itemBuilder: (context, index) {
                        return _PersonRow(
                          person: _filtered[index],
                          color: _colors[index % _colors.length],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  static const _colors = [
    CupertinoColors.activeBlue,
    CupertinoColors.activeGreen,
    CupertinoColors.systemPurple,
    CupertinoColors.systemOrange,
  ];
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({required this.person, required this.color});

  final Person person;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final initials = '${person.nombre[0]}${person.apellido[0]}'.toUpperCase();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CupertinoColors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: CupertinoColors.white.withValues(alpha: 0.10),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.20),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w800,
                fontSize: 17,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${person.nombre} ${person.apellido}',
                  style: const TextStyle(
                    color: CupertinoColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'DNI: ${person.dni}',
                  style: const TextStyle(
                    color: CupertinoColors.systemGrey,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  person.telefono,
                  style: const TextStyle(
                    color: CupertinoColors.systemGrey2,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            CupertinoIcons.chevron_forward,
            color: CupertinoColors.systemGrey,
            size: 18,
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.search});

  final String search;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            CupertinoIcons.person_2,
            color: CupertinoColors.systemGrey,
            size: 64,
          ),
          const SizedBox(height: 14),
          Text(
            search.isEmpty
                ? 'No hay personas registradas'
                : 'Sin resultados para "$search"',
            style: const TextStyle(
              color: CupertinoColors.systemGrey,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
