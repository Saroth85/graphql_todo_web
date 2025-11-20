/// Servizio per la configurazione e gestione del client GraphQL.
/// 
/// Questo file contiene la configurazione centrale del client GraphQL utilizzato
/// nell'applicazione. Gestisce:
/// - Connessione HTTP al server GraphQL
/// - Autenticazione tramite token JWT
/// - Cache delle query GraphQL
library;

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

/// Servizio singleton per la gestione del client GraphQL.
/// 
/// Fornisce un punto di accesso centralizzato per configurare e inizializzare
/// il client GraphQL con supporto per autenticazione e caching.
/// 
/// Esempio di utilizzo:
/// ```dart
/// final client = await GraphQLService.init();
/// ```
class GraphQLService {
  /// Istanza di storage sicuro per salvare token di autenticazione.
  /// 
  /// Utilizza il keychain del sistema operativo per archiviare in modo sicuro
  /// i token di accesso. Su web, utilizza il web secure storage.
  static final storage = FlutterSecureStorage();

  /// Inizializza e restituisce un client GraphQL configurato.
  /// 
  /// Configura il client con:
  /// - **HttpLink**: Endpoint del server GraphQL
  /// - **AuthLink**: Middleware per l'autenticazione automatica
  /// - **GraphQLCache**: Cache in-memory per le query
  /// 
  /// Il token JWT viene recuperato automaticamente dallo storage sicuro e
  /// aggiunto alle richieste come header "Authorization: Bearer <token>".
  /// 
  /// Returns:
  ///   Un [ValueNotifier] contenente il [GraphQLClient] configurato.
  ///   Il ValueNotifier permette di aggiornare reattivamente il client
  ///   quando necessario (es. dopo un refresh del token).
  /// 
  /// Esempio:
  /// ```dart
  /// final client = await GraphQLService.init();
  /// // Usa il client in un GraphQLProvider
  /// GraphQLProvider(client: client, child: MyApp());
  /// ```
  static Future<ValueNotifier<GraphQLClient>> init() async {
    // Configura la connessione HTTP al server GraphQL
    // NOTA: Modifica questo URL per puntare al tuo server GraphQL
    final httpLink = HttpLink(
      'http://localhost:5001/graphql',
    );

    // Configura il middleware di autenticazione
    // Recupera automaticamente il token dallo storage e lo aggiunge alle richieste
    final authLink = AuthLink(
      getToken: () async {
        // Legge il token di accesso dallo storage sicuro
        final token = await storage.read(key: "access_token");
        
        // Restituisce il token nel formato "Bearer <token>" se presente
        // Se il token non esiste, restituisce null (nessuna autenticazione)
        return token != null ? "Bearer $token" : null;
      },
    );

    // Concatena i link: prima l'autenticazione, poi la connessione HTTP
    // Questo garantisce che ogni richiesta passi prima attraverso authLink
    final link = authLink.concat(httpLink);

    // Crea e restituisce il client GraphQL con cache in-memory
    return ValueNotifier(
      GraphQLClient(
        link: link,
        // Cache in-memory per memorizzare i risultati delle query
        // Migliora le performance evitando richieste duplicate
        cache: GraphQLCache(store: InMemoryStore()),
      ),
    );
  }
  
  /// Salva un token di autenticazione nello storage sicuro.
  /// 
  /// Parametri:
  /// - [token]: Il token JWT da salvare
  /// 
  /// Esempio:
  /// ```dart
  /// await GraphQLService.saveToken("eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...");
  /// ```
  static Future<void> saveToken(String token) async {
    await storage.write(key: "access_token", value: token);
  }
  
  /// Rimuove il token di autenticazione dallo storage sicuro.
  /// 
  /// Utilizzato tipicamente durante il logout dell'utente.
  /// 
  /// Esempio:
  /// ```dart
  /// await GraphQLService.clearToken();
  /// ```
  static Future<void> clearToken() async {
    await storage.delete(key: "access_token");
  }
}
