import 'package:flutter/material.dart';

class Galaxies extends StatelessWidget{
  const Galaxies({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: const Text('GALAXIES',
        style: TextStyle(
          fontFamily: 'Times New Roman',
          fontWeight:FontWeight.bold,
        ),),),
      body: Material(child: Expanded(
    flex: 3,
    child:Padding(
    padding: const EdgeInsets.all(16.0),
    child:SingleChildScrollView(
    child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const Text(
              'Galaxies are vast collections of stars, gas, dust, and dark matter, bound together by gravity. They come in various shapes, such as spiral, elliptical, and irregular, with sizes ranging from dwarf galaxies containing a few billion stars to giants with over a trillion stars. Our own Milky Way is a spiral galaxy, home to our solar system. Galaxies often exist in clusters and superclusters, interacting and sometimes merging over billions of years, contributing to the dynamic and evolving universe. They are the building blocks of the cosmos, each a complex and fascinating system in its own right and Here We talk About Some Major Galaxies That are Nearest and most known to earth.',
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 32),
            GestureDetector(
              onTap: () {
                // Navigate to a new screen when pressed
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>  MilkyWay()),
                );
              },
              child:
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 70,
                width: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: const LinearGradient(
                    colors:[
                      Colors.white,
                      Colors.greenAccent,
                    ],
                  ),
                  boxShadow:const [
                    BoxShadow(
                        color: Colors.white,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: Offset(-8, 0)
                    ),
                    BoxShadow(
                        color: Colors.greenAccent,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: Offset(-8, 0)
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Expanded(child: Text('      MILKYWAY',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),),)
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                // Navigate to a new screen when pressed
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>   Andromeda()),
                );
              },
              child:
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 70,
                width: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: const LinearGradient(
                    colors:[
                      Colors.blue,
                      Colors.purple,
                    ],
                  ),
                  boxShadow:const [
                    BoxShadow(
                        color: Colors.blue,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: Offset(-8, 0)
                    ),
                    BoxShadow(
                        color: Colors.purple,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: Offset(-8, 0)
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Expanded(child: Text('      ANDROMEDA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),),)
                  ],
                ),
              ),
            ),
             GestureDetector(
              onTap: () {
                // Navigate to a new screen when pressed
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>   Cigar()),
                );
              },
              child:
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 70,
                width: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: const LinearGradient(
                    colors:[
                      Colors.deepOrange,
                      Colors.green,
                    ],
                  ),
                  boxShadow:const [
                    BoxShadow(
                        color: Colors.deepOrange,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: Offset(-8, 0)
                    ),
                    BoxShadow(
                        color: Colors.green,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: Offset(-8, 0)
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Expanded(child: Text('      CIGAR',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),),)
                  ],
                ),
              ),
            ),
             GestureDetector(
              onTap: () {
                // Navigate to a new screen when pressed
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>   Whirlpool()),
                );
              },
              child:
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 70,
                width: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    colors:[
                      Colors.white,
                      Colors.greenAccent,
                    ],
                  ),
                  boxShadow:[
                    BoxShadow(
                        color: Colors.white,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: const Offset(-8, 0)
                    ),
                    BoxShadow(
                        color: Colors.greenAccent,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: const Offset(-8, 0)
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Expanded(child: Text('      WHIRLPOOL',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),),)
                  ],
                ),
              ),
            ),
             GestureDetector(
              onTap: () {
                // Navigate to a new screen when pressed
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>   Bodes()),
                );
              },
              child:
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 70,
                width: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    colors:[
                      Colors.pinkAccent,
                      Colors.blueAccent,
                    ],
                  ),
                  boxShadow:[
                    BoxShadow(
                        color: Colors.pinkAccent,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: const Offset(-8, 0)
                    ),
                    BoxShadow(
                        color: Colors.blueAccent,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: const Offset(-8, 0)
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Expanded(child: Text('      BODE\'S GALAXY',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),),)
                  ],
                ),
              ),
            ),
             GestureDetector(
              onTap: () {
                // Navigate to a new screen when pressed
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>   Backward()),
                );
              },
              child:
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 70,
                width: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    colors:[
                      Colors.indigoAccent,
                      Colors.green,
                    ],
                  ),
                  boxShadow:[
                    BoxShadow(
                        color: Colors.indigoAccent,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: const Offset(-8, 0)
                    ),
                    BoxShadow(
                        color: Colors.green,
                        spreadRadius: 1,
                        blurRadius: 16,
                        offset: const Offset(-8, 0)
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Expanded(child: Text('      BACKWARD',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),),)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),),)
    ),);
  }
}


class MilkyWay extends StatelessWidget {
  const MilkyWay({super.key});
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
    appBar: AppBar(
      backgroundColor: Colors.greenAccent,
    ),
        body:Container(
          color: Colors.black,
          child:  Column(
            children: [
              // Image section
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/milkyway.jpg', // Replace with your image URL
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Scrollable text section
              const Expanded(
                flex: 3,
                child:Padding(
                  padding: EdgeInsets.all(16.0),
                  child:SingleChildScrollView(

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          'MIKYWAY GALAXY',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: Text(
                          'ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      InfoRow(title: 'CONSTELLATION', info: 'SAGITTARIUS,ORION,CANIS\nMAJOR,SCORPIUS,ARA'),
                      SizedBox(height: 10),
                      InfoRow(title: 'APARENT MAGNITUDE', info: '5'),
                      SizedBox(height: 10),
                      InfoRow(title: 'RIGHT ASCENSION', info: '12H 49M 44.30S'),
                      SizedBox(height: 10),
                      InfoRow(title: 'DECLINATION', info: '+27.4° (B1950)'),
                      SizedBox(height: 30),
                      Text(
                        'The Milky Way Is A Huge Collection Of Stars,Dust And Gas. It\'s Called A Spiral Galaxy Because If You Could View It From The Top Or Bottom, It Would Look Like A Spinning Pinwheel. The Sun Is Located On One Of The Spiral Arms, About 25,000 Light-Years Away From The Center Of The Galaxy.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
class Andromeda extends StatelessWidget {
  const Andromeda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar: AppBar(
      backgroundColor: Colors.greenAccent,
    ),
        body:Container(
          color: Colors.black,
          child:  Column(
            children: [
              // Image section
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/andromeda.jpg', // Replace with your image URL
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Scrollable text section
              const Expanded(
                flex: 3,
                child:Padding(
                  padding: EdgeInsets.all(16.0),
                  child:SingleChildScrollView(child:  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          'ANDROMEDA GALAXY',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: Text(
                          'ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      InfoRow(title: 'CONSTELLATION', info: 'ANDROMEDA'),
                      SizedBox(height: 10),
                      InfoRow(title: 'APARENT MAGNITUDE', info: '3.4'),
                      SizedBox(height: 10),
                      InfoRow(title: 'RIGHT ASCENSION', info: '00H 42M 44.30S'),
                      SizedBox(height: 10),
                      InfoRow(title: 'DECLINATION', info: '+41.16° 08.99M'),
                      SizedBox(height: 30),
                      Text(
                        'The Great Andromeda Galaxy, NGC 224, const. Andromeda is a spiral galaxy which contains approximately one trillion stars. It is both the nearest major galaxy to the Milky Way and the largest galaxy in our Local Group. The Andromeda Galaxy is approximately 2.5 million light-years away from Earth',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
class Whirlpool extends StatelessWidget {
  const Whirlpool({super.key});
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar:AppBar(
        backgroundColor: Colors.greenAccent,
      ),
        body:Container(
          color: Colors.black,
          child:  Column(
            children: <Widget>[
              // Image section
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/whirlpool.jpeg', // Replace with your image URL
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Scrollable text section
              const Expanded(
                flex: 3,
                child:Padding(
                  padding: EdgeInsets.all(16.0),
                  child:SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          'WHIRLPOOL GALAXY',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: Text(
                          'ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      InfoRow(title: 'CONSTELLATION', info: 'CANES VENATICI'),
                      SizedBox(height: 10),
                      InfoRow(title: 'APARENT MAGNITUDE', info: '8.4'),
                      SizedBox(height: 10),
                      InfoRow(title: 'RIGHT ASCENSION', info: '13H 29M 52.50S'),
                      SizedBox(height: 10),
                      InfoRow(title: 'DECLINATION', info: '+47.11° 40.01M'),
                      SizedBox(height: 30),
                      Text(
                        'Messier 51 (The Whirlpool Galaxy, NGC 5194, const. Canes Venatici) is a beautiful example of a face-on spiral galaxy. The obvious spiral shape of this object is what gave it the name, Whirlpool. It was the first spiral galaxy to be discovered. Careful observation reveals that this object is actually two galaxies. The second, known as NGC 5195, is interacting with M51. It was discovered by Charles Messier in 1773 while observing a comet. M51 is located about 37 million light-',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),)
                ),
              ),
            ],
          ),
        ),
      )
    ;
  }
}
class Bodes extends StatelessWidget {
  const Bodes({super.key});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
      ),
        body:Container(
          color: Colors.black,
          child:  Column(
            children: [
              // Image section
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/bode.jpeg', // Replace with your image URL
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Scrollable text section
              const Expanded(
                flex: 3,
                child:Padding(
                  padding: EdgeInsets.all(16.0),
                  child:SingleChildScrollView(child:  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          'BODE\'S GALAXY',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: Text(
                          'ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      InfoRow(title: 'CONSTELLATION', info: 'URSA MAJOR'),
                      SizedBox(height: 10),
                      InfoRow(title: 'APARENT MAGNITUDE', info: '6.9'),
                      SizedBox(height: 10),
                      InfoRow(title: 'RIGHT ASCENSION', info: '09H 55M 33.20S'),
                      SizedBox(height: 10),
                      InfoRow(title: 'DECLINATION', info: '+69.03°'),
                      SizedBox(height: 30),
                      Text(
                        'Messier 81 (NGC 3031, const. Ursa Major) a beautiful spiral galaxy. It is the brightest member of a group of galaxies called the M81 group. This galaxy is believed to have interacted with its close neighbor, M82, at some point in the past. It was also the site of a supernova explosion in 1993. M81 is located approximately 12 million light- years from Earth.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
class Backward extends StatelessWidget {
  const Backward({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
  appBar: AppBar(
    backgroundColor: Colors.greenAccent,
  ),
        body:Container(
          color: Colors.black,
          child:  Column(
            children: [
              // Image section
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/backward.jpg', // Replace with your image URL
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Scrollable text section
              const Expanded(
                flex: 3,
                child:Padding(
                  padding: EdgeInsets.all(16.0),
                  child:SingleChildScrollView(child:  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          'BACKWARD GALAXY',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: Text(
                          'ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      InfoRow(title: 'CONSTELLATION', info: 'CENTARIUS'),
                      SizedBox(height: 10),
                      InfoRow(title: 'APARENT MAGNITUDE', info: '12.6'),
                      SizedBox(height: 10),
                      InfoRow(title: 'RIGHT ASCENSION', info: '12H 42M 03.09S'),
                      SizedBox(height: 10),
                      InfoRow(title: 'DECLINATION', info: '+40.44°35M'),
                      SizedBox(height: 30),
                      Text(
                        'The spiral galaxy, NGC 4622 (also called Backward galaxy), lies approximately 111 million light years away from Earth in the constellation Centaurus. NGC 4622 is an example of a galaxy with leading spiral arms.[2] Each spiral arm winds away from the center of the galaxy and ends at an outermost tip that "points" in a certain direction (away from the arm). Spiral arms were thought to always trail, meaning that the outermost tip of every spiral arm points away from the direction of the disk\'s orbital rotation. This is true of the inner spiral arm of NGC 4622 but not of its outer spiral arms. The outer arms of NGC 4622 are instead leading spiral arms, meaning the tips of the spiral arms point towards the direction of disk rotation. This may be the result of a gravitational interaction between NGC 4622 and another galaxy or the result of a merger between NGC 4622 and a smaller object.[2]',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
class Cigar extends StatelessWidget {
  const Cigar({super.key});
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
      ),
        body:Container(
          color: Colors.black,
          child:  Column(
            children: [
              // Image section
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/cigar.jpg', // Replace with your image URL
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Scrollable text section
              const Expanded(
                flex: 3,
                child:Padding(
                  padding: EdgeInsets.all(16.0),
                  child:SingleChildScrollView(child:  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Text(
                          'CIGAR GALAXY',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: Text(
                          'ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      InfoRow(title: 'CONSTELLATION', info: 'URSA MAJOR'),
                      SizedBox(height: 10),
                      InfoRow(title: 'APARENT MAGNITUDE', info: '8.4'),
                      SizedBox(height: 10),
                      InfoRow(title: 'RIGHT ASCENSION', info: '09H 55M 52.50S'),
                      SizedBox(height: 10),
                      InfoRow(title: 'DECLINATION', info: '+69.40°'),
                      SizedBox(height: 30),
                      Text(
                        'Messier 82 (NGC 3034, const. Ursa Major) is another member of the M81 group of galaxies found in the region of Ursa Major. This object is officially classified as an irregular galaxy. The elongated shape of this galaxy has earned it the name Cigar Galaxy. M82 is a strong source of infrared radiation. In fact, it is the brightest galaxy in the sky in infrared light. This galaxy is located about 12 million light-years from Earth.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),),
                ),
              ),
            ],
          ),
        ),
      );
  }
}

class InfoRow extends StatelessWidget {
  final String title;
  final String info;

  const InfoRow({super.key, required this.title, required this.info});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$title: ',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        Expanded(
          child: Text(
            info,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}