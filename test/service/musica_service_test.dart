import 'package:flutter_test/flutter_test.dart';
import 'package:musicas_app/model/musica.dart';
import 'package:musicas_app/service/musica_service.dart';

void main() {
  test("deve transformar em json", () {
    final musica = Musica(
      titulo: "Numb",
      artista: "Linkin Park",
      album: "Meteora",
      ano: 2003,
    );

    expect(musica.toJson(), isA<Map>());
  });

  test("deve transformar em Musica", () {
    final json = {
      "id": 1,
      "titulo": "Numb",
      "artista": "Linkin Park",
      "album": "Meteora",
      "ano": 2003,
    };

    final musica = Musica.fromJson(json);

    expect(musica.id, equals(1));
    expect(musica.titulo, equals("Numb"));
    expect(musica.artista, equals("Linkin Park"));
    expect(musica.album, equals("Meteora"));
    expect(musica.ano, equals(2003));
  });

  test("ao acessar a api deve retornar uma lista de musicas", () async {
    final service = MusicaApi();

    final resposta = await service.listar();

    if (resposta.isOk) {
      print("adicionou");
    } else {
      print("erro");
    }
  });

  test("deve buscar uma musica pelo id", () async {
    final service = MusicaApi();

    final resposta = await service.buscar(1);

    if (resposta.isOk) {
      print(resposta.body!.titulo);
    } else {
      print("erro");
    }
  });

  test("deve criar uma musica nova", () async {
    final musica = Musica(
      titulo: "Believer",
      artista: "Imagine Dragons",
      album: "Evolve",
      ano: 2017,
    );

    final service = MusicaApi();

    final resposta = await service.cadastrar(musica);

    expect(resposta.isOk, true);

    if (resposta.isOk) {
      print("adicionou");
    } else {
      print("erro");
    }
  });

  test("deve atualizar uma musica", () async {
    final musica = Musica(
      titulo: "Numb Atualizada",
      artista: "Linkin Park",
      album: "Meteora",
      ano: 2003,
    );

    final service = MusicaApi();

    final resposta = await service.atualizar(1, musica);

    expect(resposta.isOk, true);

    if (resposta.isOk) {
      print("atualizou");
    } else {
      print("erro");
    }
  });

  test("deve excluir uma musica", () async {
    final service = MusicaApi();

    final resposta = await service.excluir(5);

    expect(resposta.isOk, true);

    if (resposta.isOk) {
      print("excluiu");
    } else {
      print("erro");
    }
  });

  test("deve retornar erro ao buscar musica inexistente", () async {
    final service = MusicaApi();

    final resposta = await service.buscar(9999);

    expect(resposta.statusCode, 404);

    if (resposta.statusCode == 404) {
      print("musica não encontrada");
    } else {
      print("erro");
    }
  });
}
