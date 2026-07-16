import 'package:flutter/material.dart';

import 'http_logger_screen.dart';

class FloatingLogButton extends StatefulWidget {
  const FloatingLogButton({
    super.key,
    this.onOpenLogger,
  });

  final VoidCallback? onOpenLogger;

  @override
  State<FloatingLogButton> createState() =>
      _FloatingLogButtonState();
}

class _FloatingLogButtonState extends State<FloatingLogButton> {

  bool _expanded = false;


  void _openLogger(BuildContext context) {

    if (widget.onOpenLogger != null) {
      widget.onOpenLogger!();
      return;
    }


    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const HttpLoggerScreen(),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {

    return Stack(
      alignment: Alignment.bottomRight,
      children: [


        if (_expanded)

          Padding(
            padding: const EdgeInsets.only(
              bottom: 60,
              right: 10,
            ),

            child: FloatingActionButton.extended(

              heroTag: "httpLoggerButton",

              backgroundColor:
                  Colors.blue,

              onPressed: () =>
                  _openLogger(context),

              icon: const Icon(
                Icons.http,
                color: Colors.white,
              ),

              label: const Text(
                "HTTP Logs",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ),



        Padding(
          padding: const EdgeInsets.all(10),

          child: FloatingActionButton(

            heroTag: "httpLoggerMenu",

            mini: true,

            onPressed: () {

              setState(() {
                _expanded = !_expanded;
              });

            },

            child: Icon(
              _expanded
                  ? Icons.close
                  : Icons.history,

              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}