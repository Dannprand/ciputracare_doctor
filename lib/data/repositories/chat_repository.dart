/// Chatbot CipCare. Hanya mengembalikan jawaban; tidak menulis apa pun ke Medinfras.
abstract interface class ChatRepository {
  Future<String> jawab(String pertanyaan);
}
