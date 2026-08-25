import 'package:flutter_test/flutter_test.dart';
import 'package:musicas_app/model/musica.dart';

void main() {
  test('deve converter JSON para Musica', () {
    final json = {
      'id': 1,
      'titulo': 'Numb',
      'artista': 'Linkin Park',
      'album': 'Meteora',
      'ano': 2003,
    };

    final musica = Musica.fromJson(json);

    expect(musica.id, 1);
    expect(musica.titulo, 'Numb');
    expect(musica.artista, 'Linkin Park');
    expect(musica.album, 'Meteora');
    expect(musica.ano, 2003);
  });

  test('deve converter Musica para JSON', () {
    final musica = Musica(
      id: 1,
      titulo: 'Numb',
      artista: 'Linkin Park',
      album: 'Meteora',
      ano: 2003,
    );

    final json = musica.toJson();

    expect(json['id'], 1);
    expect(json['titulo'], 'Numb');
    expect(json['artista'], 'Linkin Park');
    expect(json['album'], 'Meteora');
    expect(json['ano'], 2003);
  });

  test(
    'deve manter os dados na conversão JSON para Musica e novamente para JSON',
    () {
      final jsonOriginal = {
        'id': 1,
        'titulo': 'Numb',
        'artista': 'Linkin Park',
        'album': 'Meteora',
        'ano': 2003,
      };

      final musica = Musica.fromJson(jsonOriginal);

      final jsonFinal = musica.toJson();

      expect(jsonFinal, jsonOriginal);
    },
  );
}
