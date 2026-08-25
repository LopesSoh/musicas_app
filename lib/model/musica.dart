class Musica {
  int? id;
  String titulo;
  String artista;
  String album;
  int ano;

  Musica({
    this.id,
    required this.titulo,
    required this.artista,
    required this.album,
    required this.ano,
  });

  factory Musica.fromJson(Map<String, dynamic> json) {
    return Musica(
      id: json['id'],
      titulo: json['titulo'],
      artista: json['artista'],
      album: json['album'],
      ano: json['ano'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'artista': artista,
      'album': album,
      'ano': ano,
    };
  }
}
