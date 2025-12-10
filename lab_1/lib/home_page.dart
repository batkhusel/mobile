import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isStarred = false;
  int _rating = 40; //

  void _toggleStar() {
    setState(() {
      _isStarred = !_isStarred;
      // Example: update rating count dynamically
      _rating += _isStarred ? 1 : -1;
    });
  }

  Widget _buildButton(IconData icon, String label, VoidCallback onPressed) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(icon, size: 28, color: Colors.blue),
          onPressed: onPressed,
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.blue,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 5),
        Image.asset('images/mob.jpg'),
        const SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
          ), // add spacing left/right
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Oeschinen Lake camp ground.',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Kandersteg, Switzerland',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color.fromARGB(255, 49, 44, 44),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: Icon(
                      _isStarred ? Icons.star : Icons.star_border,
                      color: _isStarred ? Colors.yellow : Colors.grey,
                      size: 30,
                    ),
                    onPressed: _toggleStar,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$_rating',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildButton(Icons.call, "CALL", () {
              // add call action here
            }),
            _buildButton(Icons.near_me, "ROUTE", () {
              // add route action here
            }),
            _buildButton(Icons.share, "SHARE", () {
              // add share action here
            }),
          ],
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: const Text(
            "Oeschinen Lake lies at the foot of the Blüemlisalp in the Bernese Alps. "
            "Situated above Kandersteg, it is one of the most beautiful alpine lakes in Switzerland. "
            "Visitors enjoy hiking, rowing, and swimming in summer, while the surrounding area "
            "offers skiing and sledding in winter.",
            textAlign: TextAlign.justify,
            style: TextStyle(
              fontSize: 15,
              height: 1.4,
              color: Color.fromARGB(221, 21, 16, 16),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
