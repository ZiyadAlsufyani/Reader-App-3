import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:flutter/material.dart';

class LambdaTestScreen extends StatefulWidget {
  const LambdaTestScreen({super.key});

  @override
  State<LambdaTestScreen> createState() => _LambdaTestScreenState();
}

class _LambdaTestScreenState extends State<LambdaTestScreen> {
  String _result = 'Press the button to invoke Lambda';
  bool _isLoading = false;

  Future<void> invokeLambda() async {
    setState(() {
      _isLoading = true;
      _result = 'Invoking Lambda...';
    });

    try {
      // The API name 'testApi' comes from amplify/backend/backend-config.json
      // The path '/test' comes from amplify/backend/api/testApi/cli-inputs.json
      final restOperation = Amplify.API.get(
        '/test',
        apiName: 'testApi',
      );

      final response = await restOperation.response;

      safePrint('Response Status Code: ${response.statusCode}');
      safePrint('Response Body: ${response.body}');

      if (mounted) {
        setState(() {
          _result = 'Status: ${response.statusCode}\nBody: ${response.body}';
        });
      }
    } on ApiException catch (e) {
      safePrint('GET call failed: $e');
      if (mounted) {
        setState(() {
          _result = 'Error: ${e.message}';
        });
      }
    } catch (e) {
      safePrint('Error: $e');
      if (mounted) {
        setState(() {
          _result = 'Error: $e';
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lambda Test')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _result,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: invokeLambda,
                      child: const Text('Invoke /test'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
