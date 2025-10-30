import 'dart:convert';
import 'package:http/http.dart' as http;

class ChatService {
  //  IMPORTANT: Replace 'YOUR_API_KEY_HERE' with your actual Gemini API Key
  // You can get one from Google AI Studio: https://aistudio.google.com/app/apikey
  final String apiKey = 'AIzaSyBNrmhoM7caQLw90wGeW4363hhoOcELpsc'; // Use your actual key here

  //  Send a message to the Gemini API and get a response
  Future<String> sendMessage(String message) async {
    //  Use the v1beta endpoint and the recommended model for stability
    const modelName = 'gemini-2.5-flash-preview-09-2025';
    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/$modelName:generateContent?key=$apiKey',
    );

    // 💡 System instruction ensures the model always acts as a movie assistant
    final systemInstruction = "You are a friendly Movie AI Assistant 🎬. Answer movie-related questions, recommend films, and summarize plots.";

    try {
      // 📦 Prepare the request body with system instruction
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "systemInstruction": {
            "parts": [{"text": systemInstruction}]
          },
          "contents": [
            {
              "parts": [
                {
                  "text": message // Send the user's message directly as the query
                }
              ]
            }
          ]
        }),
      );

      // If request successful (status code 200), extract the model's reply
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data['candidates']?[0]?['content']?['parts']?[0]?['text'];

        // Handle case where the response might be empty
        return text?.trim() ?? "Sorry, I couldn’t generate a response. Please try rephrasing your question 😅";
      } else {
        //  Print full error body for debugging the API error
        print('Gemini API Error ${response.statusCode}: ${response.body}');
        return "Sorry, Gemini API returned an error (Code: ${response.statusCode}). Check the console for details.";
      }
    } catch (e) {
      //  Handle network or parsing exceptions
      print("Exception during API call: $e");
      return "Something went wrong (Network or exception). Please check your internet connection and API key setup.";
    }
  }
}