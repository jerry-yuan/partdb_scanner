import 'dart:convert';
import 'package:http/http.dart' as http;

/// Decodes a response body as UTF-8.
///
/// `http.Response.body` falls back to Latin-1 when the `Content-Type`
/// header carries no `charset`; Part-DB returns `application/ld+json`
/// without one, which turned CJK category/part names into mojibake.
/// The API always speaks UTF-8, so decode the raw bytes directly.
String decodeResponseBody(http.Response response) =>
    utf8.decode(response.bodyBytes, allowMalformed: true);
