import 'package:flutter/material.dart';
import '../data/heroes.dart';
import '../model/hero_item.dart';
import '../widgets/hero_card.dart';
import '../l10n/app_localizations.dart';
import 'detail_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final Set<String> _favorites = {};
  String _query = '';
  int _destination = 0;

  bool _matches(HeroItem hero) {
    // R2: filtrar por nombre, ignorando mayúsculas y espacios exteriores.
    final query = _query.trim().toLowerCase();
    return hero.name.trim().toLowerCase().contains(query);
  }

  Future<void> _changeFavorite(HeroItem hero) async {
    // En el caso en el que no esté en favoritos actualizas el estado
    if (!_favorites.contains(hero.id)) {
      setState(() {
        _favorites.add(hero.id);
      });
      // Recordatorio esto está puesto para que no salte el mensaje luego
      return;
    }

    final t = AppLocalizations.of(context)!;
    //Un booleano que espera al dialogo que salte
    var booleano = await showDialog<bool>(
      //COntexto
      context: context,
      //Builder
      builder: (dialogContext) => AlertDialog(
        //El titulo
        title: Text(t.confirmTitle),
        //el mensaje que te pregunta si lo eliminarás o no
        content: Text(t.confirmMessage),
        actions: [
          TextButton(
            // En el momento que presione devuelve false
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(t.cancel),
          ),
          TextButton(
            //Lo mismo pero al revés
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(t.remove),
          ),
        ],
      ),
    );

    if (!booleano!) {
      return;
    } else {
      setState(() {
        _favorites.remove(hero.id);
      });
    }
  }

  Future<void> _open(HeroItem hero) async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            DetailScreen(hero: hero, favorite: _favorites.contains(hero.id)),
      ),
    );
    if (!mounted || changed != true) return;
    await _changeFavorite(hero);
    // R3: aplicar la intención devuelta por el detalle.
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    //Esto lo itera y lo comprueba uno por uno en el caso de que sea true el matches se va a mostrar
    //En el caso que esté vacio el buscador todos son true
    List<HeroItem> shown = <HeroItem>[];
    //EN EL ANTERIOR CASO PETABA AL ACTUALIZAR CONSTANTEMENTE EN CADA COMPROBACIÓN DEL .WHERE
    //AHORA SE ASIGNA LA VARIABLE HEROES Y VA MÁS FLUIDO
    if (_query.isNotEmpty) {
      shown = heroes
          .where(
            (h) =>
                (_destination == 0 || _favorites.contains(h.id)) && _matches(h),
          )
          .toList();
    }
    if (_query.isEmpty) {
      shown = heroes
          .where((h) => (_destination == 0 || _favorites.contains(h.id)))
          .toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('MarvelHeroes'),
        actions: [
          IconButton(
            tooltip: t.about,
            icon: const Icon(Icons.info_outline),
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'MarvelHeroes UD2',
              applicationVersion: const String.fromEnvironment(
                'APP_LABEL',
                defaultValue: 'Aula 1',
              ),
              children: [Text(t.memoryNote)],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                key: const ValueKey('search'),
                decoration: InputDecoration(
                  labelText: t.search,
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                ),
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
            Expanded(
              //Aquí se comprueba si en el buscador está vacio
              //SI estaá vacio va a devolver el texto de no resultados
              child: shown.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          _destination == 1 && _favorites.isEmpty
                              ? t.noFavorites
                              : t.noResults,
                        ),
                      ),
                    )
                  : LayoutBuilder(
                      builder: (context, constraints) {
                        // Android puede anunciar ancho cero durante el primer fotograma.
                        if (constraints.maxWidth <= 16)
                          return const SizedBox.shrink();
                        // R5: una columna <600; dos >=600 píxeles lógicos.
                        final columns = constraints.maxWidth < 600 ? 1 : 2;
                        return SingleChildScrollView(
                          key: const ValueKey('catalog-scroll'),
                          padding: const EdgeInsets.all(8),
                          child: Wrap(
                            children: [
                              for (final hero in shown)
                                SizedBox(
                                  width: (constraints.maxWidth - 16) / columns,
                                  child: HeroCard(
                                    hero: hero,
                                    favorite: _favorites.contains(hero.id),
                                    onOpen: () => _open(hero),
                                    onFavorite: () => _changeFavorite(hero),
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _destination,
        onDestinationSelected: (value) => setState(() => _destination = value),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.grid_view),
            label: t.catalog,
          ),
          NavigationDestination(
            icon: const Icon(Icons.favorite),
            label: t.favorites,
          ),
        ],
      ),
    );
  }
}
