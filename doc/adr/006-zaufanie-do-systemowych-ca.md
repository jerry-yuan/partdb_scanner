# ADR-006: Zaufanie do systemowego magazynu CA na Androidzie

- **Status:** Zaakceptowany
- **Data:** 2026-12-04

## Kontekst

Aplikacja łączy się z samodzielnie hostowanym Part-DB. Część instalacji używa
HTTPS z prywatnym CA (self-signed), który jest zainstalowany na urządzeniu —
ręcznie albo przez MDM/profil enterprise. Android ufa takiemu certyfikatowi,
ale `dart:io`/Flutter **nie korzysta z magazynu certyfikatów systemu**.
`HttpClient` weryfikuje TLS względem korzeni wkompilowanych w silnik Fluttera,
więc połączenie kończyło się błędem `CERTIFICATE_VERIFY_FAILED` mimo poprawnie
skonfigurowanego telefonu.

Wyłączenie weryfikacji (`badCertificateCallback => true`) usuwa problem, ale
otwiera aplikację na ataki man-in-the-middle i nie jest akceptowalne dla
tokenów API oraz danych magazynowych.

## Decyzja

1. `MainActivity` udostępnia przez `MethodChannel`
   (`com.bartkepl.partdb_scanner/system_ca`) listę zaufanych korzeni Androida.
   Pochodzą one z trzech źródeł, scalanych bez duplikatów:
   - `TrustManagerFactory` z domyślnym magazynem (`AndroidCAStore`) —
     certyfikaty systemowe, użytkownika i MDM;
   - bezpośrednio `KeyStore` typu `AndroidCAStore` — niektóre ROM-y ukrywają
     aliasy użytkownika przed menedżerem zaufania;
   - katalogi `/system/etc/security/cacerts`, APEX Conscrypt oraz
     `/data/misc/keychain/cacerts-added` — Android 14+ potrafi ignorować
     certyfikaty dopisane tylko do `/system`.
2. `SystemHttpClient.create()` tworzy `SecurityContext(withTrustedRoots: true)`,
   dodaje do niego otrzymane PEM-y i zwraca `IOClient` z takim `HttpClient`.
3. `ApiService` i `OAuthService` korzystają z tego samego klienta, więc wymiana
   tokenów OAuth również ufa systemowym CA.
4. Zwykła walidacja łańcucha i nazwy hosta pozostaje włączona. Jeśli kanał
   platformowy jest niedostępny (testy, inne platformy) lub magazyn nie da się
   odczytać, aplikacja wraca do domyślnych korzeni Dart.
5. Do weryfikacji na urządzeniu ekran konfiguracji pokazuje liczbę dodanych
   certyfikatów oraz wystawcę ostatniego odrzuconego certyfikatu serwera.

## Konsekwencje

- Prywatne CA zarządzane przez system działają bez konfiguracji w aplikacji.
- Aplikacja ufa wszystkim korzeniom zaufanym przez Androida, w tym
  certyfikatom dodanym ręcznie przez użytkownika. To celowe: taki sam zakres
  zaufania ma system, a użytkownik instalując CA świadomie go rozszerza.
- Nadal nie ma pinningu certyfikatu ani możliwości zaakceptowania dowolnego
  certyfikatu.
- Ekran zgody OAuth otwiera przeglądarkę/Custom Tabs, która ma własny magazyn
  zaufania; jeśli przeglądarka nie ufa prywatnemu CA, logowanie OAuth nadal
  wymaga certyfikatu zaufanego przez przeglądarkę. Tryb tokena API tego nie
  dotyczy.

## Rozważane alternatywy

- **`badCertificateCallback` zwracające `true`** — proste, ale wyłącza
  weryfikację TLS. Odrzucone.
- **Dołączenie CA jako assetu i `setTrustedCertificatesBytes`** — działa tylko
  dla jednego, z góry znanego certyfikatu; nie obsługuje CA zarządzanego
  centralnie przez MDM. Odrzucone.
- **Zastąpienie `http` natywnym stosem Androida (np. Cronet)** — wiernie
  stosuje politykę Network Security Config, ale wymaga nowej zależności i
  przepisania całej warstwy HTTP. Możliwe w przyszłości, jeśli potrzebny
  będzie pinning lub polityki per-domena.
