import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/data/model/text_line.dart';
import 'package:tplayer_content/page_main/text_line/text_line.dart';
import 'package:tplayer_content/state/text_file.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tplayer_content/visibility_detector/render_visibility_detector.dart';
import 'package:tplayer_content/visibility_detector/visibility_detector.dart';

typedef IndexInfo = ({int i, VisibilityInfo info});

class LinesBlock extends StatefulWidget {
  const LinesBlock({super.key});

  @override
  State<StatefulWidget> createState() => _LinesBlockState();
}

class CustomSliverChildBuilderDelegate extends SliverChildBuilderDelegate {
  CustomSliverChildBuilderDelegate(
    super.builder, {
    super.childCount,
    this.onFinishLayout,
  });

  void Function(int, int)? onFinishLayout;

  @override
  void didFinishLayout(int firstIndex, int lastIndex) {
    onFinishLayout?.call(firstIndex, lastIndex);
    super.didFinishLayout(firstIndex, lastIndex);
  }
}

class _LinesBlockState extends State<LinesBlock> {
  late final ScrollController _controller;
  final List<GlobalKey> _keys = List<GlobalKey>.empty(growable: true);
  GlobalKey key(int i) {
    if (i < _keys.length) return _keys[i];
    _keys.addAll(
      List<GlobalKey>.generate((i - _keys.length) + 1, (_) => GlobalKey()),
    );
    return _keys[i];
  }

  final String _emptyLinesTitle = 'Open .json text file';

  double _topOffsetY = 0;

  void onFileJson() {
    try {
      final json = jsonDecode(fileJson);
      List<dynamic> lines = json['lines'];
      BlocProvider.of<TextFileBloc>(context).add(
        TextFileUpdate(
          lines.mapIndexed((index, element) {
            return TextLineDataModel(
              text: element['text'],
              order: index,
              id: index,
              audioStart: element['start'],
              audioEnd: element['end'],
            );
          }).toList(),
        ),
      );
    } catch (e) {
      print(e.toString());
      final List<TextLineDataModel> data = List<TextLineDataModel>.empty(
        growable: true,
      );
      data.add(TextLineDataModel(text: e.toString()));
      BlocProvider.of<TextFileBloc>(context).add(TextFileUpdate(data));
    }
  }

  @override
  void initState() {
    _controller = ScrollController();

    //onFileJson();

    WidgetsBinding.instance.addPostFrameCallback((Duration duration) {
      final renderBox = context.findRenderObject() as RenderBox;
      final topOffseY = renderBox.localToGlobal(.zero).dy;
      _topOffsetY = topOffseY;
    });

    BlocProvider.of<TextFileBloc>(context).setCallbackOnInsertAt((int index) {
      if (index < _keys.length) {
        _keys.insert(index, GlobalKey());
      } else {
        _keys.add(GlobalKey());
      }
    });

    BlocProvider.of<TextFileBloc>(context).setCallbackOnDeleteAt((int index) {
      _keys.removeAt(index);
    });
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _animateScrollTo(double correctPixels) => _controller.position.animateTo(
    correctPixels,
    duration: Duration(milliseconds: 100),
    curve: Curves.easeOut,
  );

  @override
  Widget build(BuildContext context) {
    List<TextLineDataModel> textLines = BlocProvider.of<TextFileBloc>(
      context,
      listen: true,
    ).state;
    if (textLines.isEmpty) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondaryContainer,
        ),
        child: Row(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            SizedBox(
              height: 60,
              child: Text(
                _emptyLinesTitle,
                style: TextStyle(
                  fontSize: 18,
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                ),
              ),
            ),
          ],
        ),
      );
    }
    int childCount = textLines.length;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: ColorScheme.of(context).surfaceContainerHigh,
      ),
      child: Row(
        crossAxisAlignment: .center,
        children: [
          Expanded(
            child: Align(
              alignment: .topCenter,
              child: SizedBox(
                width: 1100,
                child: ListView.custom(
                  clipBehavior: .none,
                  controller: _controller,
                  childrenDelegate: CustomSliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                      // BlocProvider.of<ScrollChildBloc>(
                      //   context,
                      //   listen: false,
                      // ).add(ScrollChildAdd(index));
                      // last item is filler of remaining space
                      if (index == (childCount)) {
                        return ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: 0,
                            maxHeight: MediaQuery.sizeOf(context).height / 2.5,
                          ),
                          child: Container(
                            margin: .directional(top: 20),
                            color: ColorScheme.of(context).surfaceContainerHigh,
                          ),
                        );
                      }
                      if (index > (childCount + 1)) {
                        return null;
                      }
                      return VisibilityDetector(
                        key: key(index),
                        child: TextLine(textLines[index], index),
                        onVisibilityChanged: (VisibilityInfo info) {
                          // TD: this callback is necessary, for the RenderVisibilityDetector.paint to set _layer
                          // that layer is used in _determineVisility to return VisibilityInfo
                        },
                      );
                    },
                    childCount: childCount + 1,
                    onFinishLayout: (int firstIndex, int secondIndex) {
                      // print('$firstIndex  - $secondIndex');
                      return;
                      WidgetsBinding.instance.addPostFrameCallback((timestamp) {
                        IndexInfo? first;
                        IndexInfo? last;
                        for (
                          int i = firstIndex;
                          i < min(childCount, secondIndex);
                          i++
                        ) {
                          VisibilityInfo? info =
                              (_keys[i].currentContext?.findRenderObject()
                                      as RenderVisibilityDetector)
                                  .getInfo();
                          if (info.visibleFraction < 1 &&
                              info.visibleFraction > 0) {
                            if (first == null) {
                              first = (i: i, info: info);
                            } else if (last == null) {
                              last = (i: i, info: info);
                              break;
                            }
                          } else if (info.visibleFraction == 1) {
                            if (first == null) {
                              first = (i: i, info: info);
                            }
                          }
                        }
                        if (first != null &&
                            last != null &&
                            first.i < last.i &&
                            first.info.visibleFraction < 1) {
                          _animateScrollTo(
                            _controller.position.pixels +
                                (_topOffsetY - first.info.bottomRight.dy).abs(),
                          );
                          return;
                        } else if (first != null &&
                            first.info.visibleFraction < 1) {}
                      });
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

const fileJson = r'''{
  "name": "los tres cerditos",
  "audio": "demo_audio.mp3",
  "lines": [
    {
      "text": "Érase una vez que había una mamá cerda que tenía tres cerditos. Ella los amaba mucho, pero no había suficiente comida para alimentarlos, así que los cerditos tuvieron que ir a buscar su suerte.",
      "start": 10,
      "end": 20
    },
    {
      "text": "El primer cerdito decidió ir al sur. Encontró a un granjero en el camino que estaba llevando un atado de paja. El cerdito preguntó respetuosamente: \"¿Podría por favor darme esa paja, para que yo pueda construir una casa?\"",
      "start": 20,
      "end": 30
    },
    {
      "text": "Como el cerdito dijo \"por favor\", el granjero le dio la paja y el cerdito construyó una bella casa. La casa tenía paredes hechas de paja, un piso hecho de paja, y adentro... una cómoda cama hecha de paja.",
      "start": 30,
      "end": 40
    },
    {
      "text": "Después de construir la casa, el cerdito decidió tomar una siesta en su cama hecha de paja. De pronto, el gran lobo malo llegó y olió al cerdito dentro de la casa, y su boca comenzó a hacerse agua.\"¡Mmmmm... emparedados de tocino!\"",
      "start": 40,
      "end": 50
    },
    {
      "text": "Así que el lobo tocó la puerta de la casa hecha de paja y dijo: \"¡Cerdito! ¡Cerdito! ¡Abre la puerta!\"",
      "start": 50,
      "end": 60
    },
    {
      "text": "Pero el cerdito vio las grandes patas del lobo a través de la cerradura. El cerdito respondió: \"¡No! ¡No! ¡No! ¡Ni por todo el oro del mundo!\"",
      "start": 60,
      "end": 70
    },
    {
      "text": "El lobo mostró sus dientes y dijo: \"Entonces soplaré y soplaré y derrumbaré tu casa.\"",
      "start": 70,
      "end": 80
    },
    {
      "text": "Así que sopló y sopló, y derrumbó la casa, y el cerdito corrió de vuelta a la casa de su madre.",
      "start": 80,
      "end": 90
    },
    {
      "text": "El segundo cerdito decidió ir al norte. Encontró a un granjero en el camino que estaba llevando un atado de madera. El cerdito preguntó respetuosamente: \"¿Discúlpeme, podría darme esa madera para construir una casa?\"",
      "start": 90,
      "end": 100
    },
    {
      "text": "Como el cerdito dijo \"discúlpeme\", el granjero le dio la madera, y el cerdito construyó una bella casa con ella. La casa tenía paredes hechas de madera, un piso hecho de madera, y adentro... una fuerte mesa hecha de madera.",
      "start": 100,
      "end": 110
    },
    {
      "text": "Después de construir la casa, el cerdito empezó a decorar su mesa hecha de madera con flores. De pronto, el gran lobo malo llegó y olió al cerdo dentro de la casa, y su estómago empezó a retumbar. \"¡Mmmmm... Puerco rostizado!\"",
      "start": 110,
      "end": 120
    },
    {
      "text": "Así que el lobo tocó la puerta de la casa hecha de madera y dijo: \"¡Cerdito! ¡Cerdito! ¡Abre la puerta!\"",
      "start": 120,
      "end": 130
    },
    {
      "text": "Pero el cerdito vio la larga nariz del lobo a través de la cerradura. El cerdito respondió: \"¡No! ¡No! ¡No! ¡Ni por todo el oro del mundo!\"",
      "start": 130,
      "end": 140
    },
    {
      "text": "El lobo mostró sus dientes y dijo: \"Entonces soplaré y soplaré y derrumbaré tu casa.\"",
      "start": 140,
      "end": 150
    },
    {
      "text": "Así que sopló y sopló y derrumbó la casa, y el cerdito corrió de vuelta a la casa de su madre... ¡Mamá cerda no estaba muy feliz!",
      "start": 150,
      "end": 160
    },
    {
      "text": "El tercer cerdito decidió ir al oeste. Encontró a un granjero en el camino que estaba llevando una carga de ladrillos. El cerdito preguntó respetuosamente: \"¡Hola señor!, ¿podría darme algunos de esos ladrillos para construir una casa?\"",
      "start": 0,
      "end": 1
    },
    {
      "text": "Como lo llamó \"señor\", el granjero le dio al cerdito algunos ladrillos, y el cerdito construyó una bella casa con ellos. La casa tenía paredes hechas de ladrillo, un piso hecho de ladrillo, y adentro... una gran chimenea hecha de ladrillo.",
      "start": 0,
      "end": 1
    },
    {
      "text": "Después de construir la casa, el cerdito empezó a cocinar una gran olla de sopa en su chimenea hecha de ladrillo. De pronto, el gran lobo malo llegó y olió al cerdo dentro de la casa, y lamió sus labios. \"¡Mmmmm... chuletas de cerdo con salsa barbacoa y frijoles verdes!\"",
      "start": 0,
      "end": 1
    },
    {
      "text": "Así que el lobo tocó la puerta de la casa hecha de ladrillo y dijo: \"¡Cerdito! ¡Cerdito!¡ ¡Abre la puerta!\"",
      "start": 0,
      "end": 1
    },
    {
      "text": "Pero el cerdito vio las grandes orejas del lobo a través de la cerradura. El cerdito respondió: \"¡No! ¡No! ¡No! ¡Ni por todo el oro en el mundo!\"",
      "start": 0,
      "end": 1
    },
    {
      "text": "El lobo mostró sus dientes y dijo: \"Entonces soplaré y soplaré y derrumbaré tu casa.\"",
      "start": 0,
      "end": 1
    },
    {
      "text": "Así que sopló y sopló. Sopló y sopló. Y sopló, y sopló y sopló; pero no pudo derrumbar la casa. Al final el lobo estuvo tan cansado que no pudo soplar más.",
      "start": 0,
      "end": 1
    },
    {
      "text": "El cerdito rio mientras removía su gran olla de sopa.",
      "start": 0,
      "end": 1
    },
    {
      "text": "Pero el lobo tenía tanta hambre de chuletas de puerco... ¡Él no se rendiría! Así que el lobo escaló al techo. \"¡Ahora atraparé a ese cerdo!\"",
      "start": 0,
      "end": 1
    },
    {
      "text": "El lobo bajó por la gran chimenea hecha de ladrillo y....¡PUM!... aterrizó de trasero en la gran olla de sopa del cerdito... ¡que estaba muy caliente! El lobo aulló y saltó fuera de la olla, y entonces corrió fuera de la casa sobando su trasero quemado.",
      "start": 0,
      "end": 1
    },
    {
      "text": "El cerdito llamó a su madre y sus dos hermanos en su celular hecho de ladrillo, y los invitó a una deliciosa cena de sopa de trasero de lobo.",
      "start": 0,
      "end": 1
    },
    {
      "text": "La sopa de trasero de lobo estuvo tan deliciosa que pronto todos querían atrapar al lobo y hacerlo sentarse en su sopa. El pobre lobo tuvo que correr muy lejos a lo profundo del bosque oscuro donde pudo vivir en paz y tranquilidad.",
      "start": 0,
      "end": 1
    }
  ]
}
''';
