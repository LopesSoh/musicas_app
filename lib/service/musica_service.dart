import 'package:get/get.dart';
import '../model/musica.dart';

class MusicaApi extends GetConnect {
  Future<Response<List<Musica>>> listar() {
    return get(
      "http://localhost:8000/musicas",
      decoder: (data) => _decoder(data),
    );
  }

  Future<Response<Musica>> buscar(int id) {
    return get(
      "http://localhost:8000/musicas/${id.toString()}",
      decoder: (data) => Musica.fromJson(data),
    );
  }

  Future<Response> cadastrar(Musica musica) {
    return post("http://localhost:8000/musicas", musica.toJson());
  }

  Future<Response> atualizar(int id, Musica musica) {
    return put(
      "http://localhost:8000/musicas/${id.toString()}",
      musica.toJson(),
    );
  }

  Future<Response> excluir(int id) {
    return delete("http://localhost:8000/musicas/${id.toString()}");
  }

  List<Musica> _decoder(List dados) {
    return dados.map((json) => Musica.fromJson(json)).toList();
  }
}
