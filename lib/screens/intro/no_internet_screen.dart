import 'package:flutter/material.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'dart:async';

class NoInternetScreen extends StatefulWidget {
  final Future<void> Function() onRetry;
  final bool popOnRestore;
  final Widget? replacementScreen;

  const NoInternetScreen({
    super.key,
    required this.onRetry,
    this.popOnRestore = true,
    this.replacementScreen,
  });

  @override
  State<NoInternetScreen> createState() => _NoInternetScreenState();
}

class _NoInternetScreenState extends State<NoInternetScreen> {
  StreamSubscription<InternetConnectionStatus>? _connectionListener;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _setupConnectionListener();
  }

  @override
  void dispose() {
    _connectionListener?.cancel();
    super.dispose();
  }

  void _setupConnectionListener() {
    _connectionListener = InternetConnectionChecker.instance.onStatusChange
        .listen((status) async {
      if (status == InternetConnectionStatus.connected) {
        await _handleInternetRestored();
      }
    });
  }

  Future<void> _handleInternetRestored() async {
    if (!mounted) return;

    setState(() => _isLoading = true);

    try {
      await widget.onRetry();

      if (!mounted) return;

      if (widget.popOnRestore) {
        if (Navigator.canPop(context)) {
          Navigator.of(context).pop();
        }
      } else if (widget.replacementScreen != null) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => widget.replacementScreen!),
        );
      }
    } catch (e) {
      debugPrint('Error handling internet restoration: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${e.toString()}')),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            const Text(
              'No Internet Connection',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'We’ll reconnect automatically when internet is back.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isLoading
                  ? null
                  : () async {
                      setState(() => _isLoading = true);
                      try {
                        final hasConnection = await InternetConnectionChecker
                            .instance.hasConnection;
                        if (hasConnection) {
                          await _handleInternetRestored();
                        } else {
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Still no internet connection')),
                          );
                        }
                      } catch (e) {
                        debugPrint('Retry error: $e');
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Error: ${e.toString()}')),
                        );
                      } finally {
                        if (mounted) {
                          setState(() => _isLoading = false);
                        }
                      }
                    },
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Retry Now'),
            )
          ],
        ),
      ),
    );
  }
}
