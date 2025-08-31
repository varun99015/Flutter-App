import 'package:flutter/material.dart';
import 'package:space_explorer/main.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/wallpaper.gif'),
              fit: BoxFit.cover,
            )
        ),
        child: Container(
          alignment: Alignment.bottomCenter,
          padding: const EdgeInsets.only(bottom: 30),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SpaceExplorer()),
              );
            },
            child: Container(
              width: 170.0,
              height: 60.0,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [
                  Colors.indigo,
                  Colors.redAccent,
                  Colors.pink,
                  Colors.yellow,
                  Colors.green,
                ]),
                boxShadow: const [ BoxShadow(
                  offset: Offset(0, 0),
                  color: Colors.white,
                  spreadRadius: 0,
                  blurRadius: 32,
                  blurStyle: BlurStyle.outer,
                )],
                color: Colors.grey,
                borderRadius: BorderRadius.circular(30.0),
              ),
              child: const Center(
                child: Text(
                  "Explore Now",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Times New Roman',
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class glowingbutton1 extends StatefulWidget {
  final Color color1;
  final Color color2;

  const glowingbutton1({super.key, this.color1 = Colors.cyan, this.color2 = Colors.greenAccent});

  @override
  State<glowingbutton1> createState() => _glowingbuttonState1();
}

class _glowingbuttonState1 extends State<glowingbutton1> {
  var glowing = false;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ObservableUniverse()),
          );
        },
        onTapUp: (val) {
          setState(() {
            glowing = false;
          });
        },
        onTapDown: (val) {
          setState(() {
            glowing = true;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 70,
          width: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              colors: [widget.color1, widget.color2],
            ),
            boxShadow: glowing ? [
              BoxShadow(
                  color: widget.color1.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color1.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
            ] : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                glowing ? Icons.star : Icons.star_border,
                color: Colors.white,
              ),
              const Expanded(
                child: Text(
                  '  Observable Universe',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    ]);
  }
}

class glowingbutton2 extends StatefulWidget {
  final Color color1;
  final Color color2;

  const glowingbutton2({super.key, this.color1 = Colors.cyan, this.color2 = Colors.greenAccent});

  @override
  State<glowingbutton2> createState() => _glowingbuttonState2();
}

class _glowingbuttonState2 extends State<glowingbutton2> {
  var glowing = false;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const DarkEnergy()),
          );
        },
        onTapUp: (val) {
          setState(() {
            glowing = false;
          });
        },
        onTapDown: (val) {
          setState(() {
            glowing = true;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 70,
          width: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              colors: [widget.color1, widget.color2],
            ),
            boxShadow: glowing ? [
              BoxShadow(
                  color: widget.color1.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color1.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
            ] : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                glowing ? Icons.blur_on : Icons.blur_on_rounded,
                color: Colors.white,
              ),
              const Expanded(
                child: Text(
                  '  Dark Matter and Energy',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    ]);
  }
}

class glowingbutton3 extends StatefulWidget {
  final Color color1;
  final Color color2;

  const glowingbutton3({super.key, this.color1 = Colors.cyan, this.color2 = Colors.greenAccent});

  @override
  State<glowingbutton3> createState() => _glowingbuttonState3();
}

class _glowingbuttonState3 extends State<glowingbutton3> {
  var glowing = false;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const NormalMatter()),
          );
        },
        onTapUp: (val) {
          setState(() {
            glowing = false;
          });
        },
        onTapDown: (val) {
          setState(() {
            glowing = true;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 70,
          width: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              colors: [widget.color1, widget.color2],
            ),
            boxShadow: glowing ? [
              BoxShadow(
                  color: widget.color1.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color1.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
            ] : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                glowing ? Icons.language : Icons.language_outlined,
                color: Colors.white,
              ),
              const Expanded(
                child: Text(
                  '  Normal Matter',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    ]);
  }
}

class glowingbutton4 extends StatefulWidget {
  final Color color1;
  final Color color2;

  const glowingbutton4({super.key, this.color1 = Colors.cyan, this.color2 = Colors.greenAccent});

  @override
  State<glowingbutton4> createState() => _glowingbuttonState4();
}

class _glowingbuttonState4 extends State<glowingbutton4> {
  var glowing = false;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CosmicEvolution()),
          );
        },
        onTapUp: (val) {
          setState(() {
            glowing = false;
          });
        },
        onTapDown: (val) {
          setState(() {
            glowing = true;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 70,
          width: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              colors: [widget.color1, widget.color2],
            ),
            boxShadow: glowing ? [
              BoxShadow(
                  color: widget.color1.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color1.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
            ] : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                glowing ? Icons.bolt : Icons.offline_bolt,
                color: Colors.white,
              ),
              const Expanded(
                child: Text(
                  '  Cosmic Evolution',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    ]);
  }
}

class glowingbutton5 extends StatefulWidget {
  final Color color1;
  final Color color2;

  const glowingbutton5({super.key, this.color1 = Colors.cyan, this.color2 = Colors.greenAccent});

  @override
  State<glowingbutton5> createState() => _glowingbuttonState5();
}

class _glowingbuttonState5 extends State<glowingbutton5> {
  var glowing = false;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ExtragalacticSpace()),
          );
        },
        onTapUp: (val) {
          setState(() {
            glowing = false;
          });
        },
        onTapDown: (val) {
          setState(() {
            glowing = true;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 70,
          width: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              colors: [widget.color1, widget.color2],
            ),
            boxShadow: glowing ? [
              BoxShadow(
                  color: widget.color1.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color1.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
            ] : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                glowing ? Icons.cloud : Icons.cloud_circle,
                color: Colors.white,
              ),
              const Expanded(
                child: Text(
                  '  Extragalactic Space',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    ]);
  }
}

class glowingbutton6 extends StatefulWidget {
  final Color color1;
  final Color color2;

  const glowingbutton6({super.key, this.color1 = Colors.cyan, this.color2 = Colors.greenAccent});

  @override
  State<glowingbutton6> createState() => _glowingbuttonState6();
}

class _glowingbuttonState6 extends State<glowingbutton6> {
  var glowing = false;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CosmologicalMysteries()),
          );
        },
        onTapUp: (val) {
          setState(() {
            glowing = false;
          });
        },
        onTapDown: (val) {
          setState(() {
            glowing = true;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 70,
          width: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              colors: [widget.color1, widget.color2],
            ),
            boxShadow: glowing ? [
              BoxShadow(
                  color: widget.color1.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.6),
                  spreadRadius: 1,
                  blurRadius: 16,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color1.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
              BoxShadow(
                  color: widget.color2.withOpacity(0.2),
                  spreadRadius: 16,
                  blurRadius: 32,
                  offset: const Offset(-8, 0)
              ),
            ] : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                glowing ? Icons.circle : Icons.circle_outlined,
                color: Colors.black,
              ),
              const Expanded(
                child: Text(
                  '  Cosmological Mysteries',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    ]);
  }
}