/// Widget riutilizzabile per la visualizzazione di messaggi di errore.
/// 
/// Questo widget fornisce un modo consistente per mostrare errori all'utente
/// attraverso l'applicazione. Centralizza lo stile e il layout dei messaggi di errore.
library;

import 'package:flutter/material.dart';

/// Widget stateless per visualizzare messaggi di errore centrati.
/// 
/// Caratteristiche:
/// - Testo centrato sullo schermo
/// - Colore rosso per indicare visivamente un errore
/// - Dimensione del font consistente (16px)
/// 
/// Esempio di utilizzo:
/// ```dart
/// if (result.hasException) {
///   return ErrorMessage("Impossibile caricare i dati");
/// }
/// ```
/// 
/// Oppure con errori dinamici:
/// ```dart
/// ErrorMessage(exception.toString());
/// ```
class ErrorMessage extends StatelessWidget {
  /// Il messaggio di errore da visualizzare.
  /// 
  /// Dovrebbe essere un testo chiaro e descrittivo che aiuti l'utente
  /// a comprendere cosa è andato storto.
  final String message;

  /// Costruttore che richiede un messaggio di errore.
  /// 
  /// Parametri:
  /// - [message]: Il testo dell'errore da mostrare (obbligatorio)
  /// - [key]: Chiave opzionale per il widget
  const ErrorMessage(this.message, {super.key});

  /// Costruisce l'interfaccia utente del messaggio di errore.
  /// 
  /// Ritorna un [Center] widget contenente un [Text] widget
  /// stilizzato in rosso con dimensione font 16.
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message,
        // Stile consistente per tutti i messaggi di errore
        style: const TextStyle(
          color: Colors.red,  // Rosso per indicare un errore
          fontSize: 16,       // Dimensione leggibile
        ),
        // Centra il testo se si estende su più righe
        textAlign: TextAlign.center,
      ),
    );
  }
}
