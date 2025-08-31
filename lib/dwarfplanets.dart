import 'package:flutter/material.dart';
class DwarfPlanets extends StatelessWidget{
  const DwarfPlanets({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: const Text('DWARF PLANETS',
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
                  'Galaxies are vast collections of stars, gas, dust, and dark matter, bound together by gravity. They come in various shapes, such as spiral, elliptical, and irregular, with sizes ranging from dwarf galaxies containing a few billion stars to giants with over a trillion stars. Our own Milky Way is a spiral galaxy, home to our solar system. Galaxies often exist in clusters and superclusters, interacting and sometimes merging over billions of years, contributing to the dynamic and evolving universe. They are the building blocks of the cosmos, each a complex and fascinating system in its own right.',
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
                      MaterialPageRoute(builder: (context) => const Pluto()),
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

                        Expanded(child: Text('      PLUTO',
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
                      MaterialPageRoute(builder: (context) =>   const ceres()),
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

                        Expanded(child: Text('      CERES',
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
                      MaterialPageRoute(builder: (context) => const  Haumea()),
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

                        Expanded(child: Text('      HAUMEA',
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
                      MaterialPageRoute(builder: (context) => const  makemake()),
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
              ],
            ),
          ),),)
      ),);
  }
}
class Pluto extends StatelessWidget {
  const Pluto({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(backgroundColor: Colors.pinkAccent,),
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
                  'assets/pluto.jpg', // Replace with your image URL
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Scrollable text section
            const Expanded(
              flex: 3,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Center(
                        child: Text(
                          'PLUTO',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      // Section: Encyclopedia
                      Center(
                        child: Text(
                          'ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      Text(
                        'EQUATORIAL DIAMETER       2 374MI\n'
                            'MASS                                      1.31 x 10^22 kg\n'
                            'SOL.CENTER DISTANCE       40.2M MI\n'
                            'ROTATION PERIOD                6.4DAYS\n'
                            'SOLAR ORBIT PERIOD        248 YEARS\n'
                            'SURFACE GRAVITY                 0.66 M/S²\n'
                            'SURFACE TEMPERATURE      -228-C',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Description
                      Text(
                        'Pluto is the largest object in the Kuiper belt. It is also the largest and the second most massive known dwarf planet in the Solar System.',
                         style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 32),

                      // Section: Composition
                      Text(
                        '\nDISCOVERY',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                       'Discovered in 1930 by astronomer Clyde Tombaugh, Pluto was originally classified as the 9th planet from the Sun. However, the discovery of similar-sized objects within the Kuiper Belt, prompted the International Astronomical Union to re-classify Pluto in 2006 a dwarf planet.',
                         style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '\nAXIAL TILT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                        'Like Uranus, Pluto is lying on its "side", with an axial tilt of 120°, leading to extreme seasonal variations. At its solstices, one- fourth of the planet is in continuous daylight, and one-fourth in continuous darkness.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '\nMOONS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                       'Pluto has five known moons: Charon, Nix, Hydra, Kerberos, and Styx. Pluto and Charon are sometimes described as a binary system because the barycenter of their orbits does not lie within either body.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class Haumea extends StatelessWidget {
  const Haumea({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(backgroundColor: Colors.pinkAccent,),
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
                  'assets/haumea.jpg', // Replace with your image URL
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Scrollable text section
            const Expanded(
              flex: 3,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Center(
                        child: Text(
                          'HAUMEA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      // Section: Encyclopedia
                      Center(
                        child: Text(
                          'ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      Text(
                        'EQUATORIAL DIAMETER       1 739MI\n'
                            'MASS                                      3.5 x 10^21 kg\n'
                            'SOL.CENTER DISTANCE       44.2M MI\n'
                            'ROTATION PERIOD                3H 42M\n'
                            'SOLAR ORBIT PERIOD        283 YEARS\n'
                            'SURFACE GRAVITY                 0.44 M/S²\n'
                            'SURFACE TEMPERATURE      -223-C',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Description

                      // Section: Composition
                      Text(
                        '\nDISCOVERY',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                        'Discovered in December 2004, Haumea is the third closest dwarf planet from the Sun and the fastest spinning known large object in the Solar System.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '\n ORIGIN',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                       'In the early Solar System, Haumea may have been much like Pluto, composed half of rock and half of water. Billions of years ago, a large object is theorized to collided with the body, knocking most of the surface ice away and imparting a rapid spin to the dwarfnet.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '\nMOONS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                        'Haumea has two moons: The larger, Hi\'iaka, is only about 1% as massive as Haumea, while the smaller, Namaka, weighs only about a tenth as much. Both moons are thought to be composed of almost pure water-ice, which may have originally come from Haumea itself',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class ceres extends StatelessWidget {
  const ceres({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(backgroundColor: Colors.pinkAccent,),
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
                  'assets/ceres.jpg', // Replace with your image URL
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Scrollable text section
            const Expanded(
              flex: 3,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Center(
                        child: Text(
                          'CERES',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      // Section: Encyclopedia
                      Center(
                        child: Text(
                          'ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      Text(
                        'EQUATORIAL DIAMETER       605 MI\n'
                            'MASS                                      9.4 x 10^20 kg\n'
                            'SOL.CENTER DISTANCE       258M MI\n'
                            'ROTATION PERIOD                9H 04M\n'
                            'SOLAR ORBIT PERIOD        4.6 YEARS\n'
                            'SURFACE GRAVITY                 0.27 M/S²\n'
                            'SURFACE TEMPERATURE      -159-F',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Description
                      Text(
                        'Ceres is the only dwarf planet located in the Inner Solar System. Although it is the smallest dwarf planet, Ceres is still the largest object in the asteroid belt - it accounts for early 1/3 of the mass of the asteroid belt,',
                            style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 32),

                      // Section: Composition
                      Text(
                        '\nDISCOVERY',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                        'Ceres was discovered in late 18th century and for 50 years it was classified as a planet. After the discovery of more bodies between Mars and Jupiter, it was demoted to the status of an asteroid. Since 2006, Ceres is classified as a dwarf planet',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '\nWATER',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                       'Approximately 1/4 of Ceres\' weight is considered to be water which would give Ceres more fresh water than there is on Earth. It is also possible that Ceres has a layer of liquid water "ocean" in its interior.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '\nMISSIONS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                        'The NASA\'s Dawn spacecraft is to be the first to explore Ceres in February 2015. Due to the abundance of ice, water, and minerals, Ceres could serve as a potential site for manned landings as well as a launching point for deep space missions.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class makemake extends StatelessWidget {
  const makemake({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(backgroundColor: Colors.pinkAccent,),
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
                  'assets/makemake.jpg', // Replace with your image URL
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Scrollable text section
            const Expanded(
              flex: 3,
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Center(
                        child: Text(
                          'MAKEMAKE',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      // Section: Encyclopedia
                      Center(
                        child: Text(
                          'ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      Text(
                        'EQUATORIAL DIAMETER       1 430MI\n'
                            'MASS                                      3x 10^21 kg\n'
                            'SOL.CENTER DISTANCE       45.6M MI\n'
                            'ROTATION PERIOD                7H 46M\n'
                            'SOLAR ORBIT PERIOD        310 YEARS\n'
                            'SURFACE GRAVITY                 0.66 M/S²\n'
                            'SURFACE TEMPERATURE      -240-C',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        '\nDISCOVERY',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                        'Discovered in March 2005, Makemake is the second furthest dwarf planet to the Sun. It is also the 3rd largest dwarf planet, just slightly smaller and dimmer than Pluto.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '\nCOMPOSITION',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                        'Makemake\'s surface is covered with large amounts of almost pure methane ice, which makes the dwarf planet appear reddish- brown in color.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '\nLACK OF DATA',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),

                      // Composition details
                      Text(
                        'With no detected moons and the lack of variations in its brightness, it is difficult to determine Makemake\'s mass, density or rotation period.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
