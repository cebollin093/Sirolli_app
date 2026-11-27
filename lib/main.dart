// pubspec.yaml -> dependencies:
//   url_launcher: ^6.3.0

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const SirolliApp());

const kAzul = Color(0xFF1F4E96);
const kAzulOscuro = Color(0xFF0F2F63);
const kCeleste = Color(0xFFEAF1FB);
const kNaranja = Color(0xFFF28C1E);
const kNaranjaClaro = Color(0xFFFFF1E0);

Future<void> abrir(String url) async {
  await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
}

class SirolliApp extends StatelessWidget {
  const SirolliApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IES Sirolli',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: kAzul),
        scaffoldBackgroundColor: const Color(0xFFF6F8FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: kAzul,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      home: const HomePage(),
    );
  }
}

// ───────────────────────── DATOS ─────────────────────────

class Carrera {
  final String nombre, duracion;
  final String? titulo, intro;
  final List<String> objetivos, areaOcupacional;
  const Carrera({
    required this.nombre,
    required this.duracion,
    this.titulo,
    this.intro,
    this.objetivos = const [],
    this.areaOcupacional = const [],
  });
}

const carreras = <Carrera>[
  Carrera(
    nombre: 'Profesorado de Educación Primaria',
    duracion: '4 Años',
    intro:
        'El profesorado de educación primaria comprende el conjunto de saberes que resultan necesarios para el desarrollo de las capacidades que definen el ejercicio de la función docente en este nivel.',
    objetivos: [
      'En función de lo dicho, la construcción y desarrollo curricular del Profesorado de Educación Primaria estará guiado por propósitos cuyo logro hará posible que los maestros estén en condiciones de:',
      'Planificar y desarrollar estrategias para la enseñanza interactiva y su evaluación didáctica.',
      'Fundamentar teóricamente su desempeño y práctica profesional, reflexionando y delimitando temáticas que aporten soluciones a los diversos problemas educativos.',
      'Repensar estrategias aúlicas que consoliden el trabajo desde y hacia las diferencias culturales, para redefinir la multiculturalidad desde la tolerancia y hacia la complementariedad entre los diferentes.',
      'Insertarse críticamente en las Instituciones educativas participando activamente en la construcción de equipos de trabajo.',
      'Reflexionar sobre las distintas perspectivas teóricas en torno de la comprensión de los sujetos de la educación primaria, atendiendo al rol que tiene la escuela en la constitución de la subjetividad de los niños en este nivel educativo.',
      'Relevar y analizar información que les permita ampliar y profundizar la comprensión de las diferentes dimensiones de la realidad educativa.',
      'Desarrollar estrategias para la coordinación y organización de los grupos de alumnos en el aula y en la escuela.',
      'Diseñar y colaborar en procesos de indagación y reflexión sobre las prácticas educativas desde las dimensiones: áulica, institucional y el contexto social de incidencia.',
      'Diseñar, concretar y evaluar estrategias para la prevención y atención de dificultades de aprendizaje, en el aula y en la escuela.',
    ],
  ),
  Carrera(
    nombre: 'Profesorado de Educación Inicial',
    duracion: '4 Años',
    titulo: 'Profesor/a de Educación Inicial',
    objetivos: [
      'La formación docente inicial, tiene como finalidad preparar profesionales capaces de enseñar, generar y transmitir los conocimientos y valores necesarios para la formación integral de las personas, el desarrollo nacional y la construcción de una sociedad más justa.',
      'Formar al futuro docente en el dominio de las habilidades pedagógicas – didácticas, acompañadas por una permanente reflexión crítica sobre las prácticas y condiciones en las que éstas se desarrollan, comprendiendo los tipos de vínculos sobre los que el docente de Nivel Inicial sostiene su tarea, a nivel institucional y comunitario.',
    ],
  ),
  Carrera(
    nombre: 'Profesorado de Educación Secundaria en Química',
    duracion: '4 Años',
    intro:
        'En la actualidad uno de los desafíos que presenta la Formación Docente Inicial para los Profesorados de Educación Secundaria es la necesidad de resignificar la profesión docente en el marco de las nuevas demandas del nivel y de las nuevas culturas juveniles.',
    objetivos: [
      'Se aspira a formar un/a profesor/a para la Educación Secundaria que sea un profesional comprometido con la disciplina y su enseñanza, mediador intercultural, animador de una comunidad educativa, promotor del respeto a la vida y a la ley en una sociedad democrática y que, desde una comprensión real de la disciplina, logre contribuir a formar ciudadanos científicamente alfabetizados.',
      'Estudiar aspectos relevantes de la Química en diferentes contextos históricos.',
      'Interpretar y aplicar modelos, teorías y metodologías de las principales ramas de la Química para resolver diversos problemas concretos relacionados con procesos químicos, reconociendo su carácter provisorio.',
      'Elaborar criterios válidos para la intervención pedagógica en el área de la Química, teniendo en cuenta el nivel psicoevolutivo y las características socioculturales de sus alumnos.',
      'Diseñar y poner en acción diferentes dispositivos pedagógicos-didácticos para la enseñanza, el aprendizaje y la evaluación de conceptos y procedimientos de la Química, reconociendo saberes previos y estrategias cognitivas de los alumnos.',
      'Diseñar, realizar y evaluar proyectos de investigación escolar en el área de la Química.',
      'Usar modelos y analogías como apoyo para la comprensión de problemas propios de la Química, y para la organización de propuestas didácticas, reconociendo los límites de estos recursos.',
    ],
  ),
  Carrera(
    nombre: 'Profesorado de Educación Secundaria en Informática',
    duracion: '4 Años',
    intro:
        'En la actualidad, la mayoría de los maestros y profesores de informática en nuestras Escuelas son Técnicos o Profesionales de probada idoneidad en el área, pero carentes del sustrato pedagógico-didáctico para establecer la interacción áulica en el proceso enseñanza-aprendizaje. La formación de Profesores en este perfil, indudablemente, actualizará las herramientas que proporciona la Internet en nuestras escuelas, incluyendo espacios específicamente diseñados para trabajar, comprender y adaptarse a la rapidez de sus cambios con eficiencia e idoneidad.',
    objetivos: [
      'Se aspira a formar un/a profesor/a para la Educación Secundaria que sea un profesional comprometido con la disciplina y su enseñanza, mediador intercultural, animador de una comunidad educativa, promotor del respeto a la vida y a la ley en una sociedad democrática y que, desde una comprensión real de la disciplina, logre contribuir a formar ciudadanos científicamente alfabetizados.',
      'Formar un docente con la capacidad de:',
      'Elaborar y ejecutar prácticas educativas en informática que sean pertinentes y acordes con la heterogeneidad de los sujetos y sus contextos, siendo capaz de desempeñar sus tareas en realidades diversas (espacios urbanos, suburbanos o rurales), demostrando atención y respeto por la diversidad de características y condiciones relacionadas con el idioma, las formas de vida de la familia, los patrones de crianza y el entorno comunitario.',
      'Reflexionar acerca de las estrategias de enseñanza y los procesos de aprendizaje de la Informática.',
      'Valorar la investigación sobre la práctica docente, como fuente de conocimiento y aprendizaje que permite renovar la mirada sobre el saber escolar y el vínculo con las necesidades e intereses de los jóvenes en el ámbito de la Informática.',
      'Garantizar el conocimiento disciplinar y didáctico necesarios para incidir en el mundo informático, donde nada está ausente, acorde a las posibilidades de los sujetos de aprendizaje del Nivel Secundario en sus distintas modalidades. También posibilitar la aplicación de sus conocimientos a otros ámbitos institucionales estatales y/o privados.',
    ],
  ),
  Carrera(
    nombre: 'Tecnicatura Superior en Laboratorio',
    duracion: '3 Años',
    titulo: 'Técnico Superior en Laboratorio',
    objetivos: [
      'Formar técnicos con sólidos conocimientos dentro del contexto de laboratorio, capaces de integrar formación de base a los nuevos conocimientos proporcionados por la carrera.',
      'Generar un espíritu crítico y creativo para afrontar una mirada innovadora los desafíos profesionales que surjan en el ámbito laboral.',
      'Formar profesionales comprometidos con el cuidado del medio ambiente, considerando el rol crucial que protagonizan la adecuada gestión de los productos químicos y biológicos manipulados y utilizados en el laboratorio.',
      'Formar profesionales con una visión amplia de las actividades que involucran el ámbito del trabajo en un laboratorio.',
      'Formar profesionales con destrezas formales y fácticas para la gestión de un laboratorio desde el aspecto administrativo y técnico.',
      'Formar profesionales conocedores de los avances tecnológicos y el uso de la informatización en la actividad de análisis químico y bioquímico.',
    ],
  ),
  Carrera(
    nombre: 'Tecnicatura Superior en Electrónica',
    duracion: '3 Años',
    objetivos: [
      'Desarrollar un conocimiento profesional sobre el campo de la Electrónica que le permita planificar estratégicamente y responder con creatividad a las demandas cambiantes del mundo del trabajo.',
      'Promover actitudes y hábitos tendientes a construir individual y socialmente el conocimiento profesional a partir del trabajo compartido, la convivencia y el compromiso social del profesional en el campo de la formación técnica específica.',
      'Valorar la necesidad de la actualización permanente, de la disposición y de la capacidad de aprender en forma autónoma que le permitan transmitir sus conocimientos a personas de igual o menor nivel de formación técnica.',
      'Potenciar su elección profesional a través de un permanente proceso de autoreflexión sobre sus aptitudes y atendiendo a las necesidades del medio socio-económico-cultural al que pertenecen.',
      'Brindar una sólida formación de fundamento en las disciplinas de soporte a la formación en electrónica.',
      'Capacitar en el área de mediciones electrónicas para poder diagnosticar las fallas de los dispositivos y equipos electrónicos.',
    ],
    areaOcupacional: [
      'Organizaciones productivas, industriales y/o comerciales de bienes y/o servicios, de carácter público o privado.',
      'Organizaciones empresariales y asociaciones de empleadores, de cualquier grado (Cámaras sectoriales, Federaciones Económicas, etc.).',
      'Organismos gubernamentales relacionados con el campo de la Electrónica.',
      'Organismos de estudio e investigación, vinculados a la temática de la profesión.',
      'Centros educativos de diferentes niveles (secundarios y/o terciarios), del sector público o privado, que lleven adelante actividades de formación profesional vinculadas a temas de la especialidad.',
    ],
  ),
  Carrera(
    nombre:
        'Tecnicatura Superior en Análisis de Sistemas con orientación en Redes Informáticas',
    duracion: '3 Años',
    titulo:
        'Técnico Superior en Analista en sistemas con orientación en redes informáticas.',
    objetivos: [
      'Diseñar aplicaciones amigables en entornos visuales, en los diferentes paradigmas de programación.',
      'Diseñar sistemas de información utilizando enfoques estructurados.',
      'Llevar a cabo tareas de instalación, configuración, mantenimiento y administración de equipos PC y redes informáticas en general.',
      'Efectuar asesoramiento técnico sobre especificaciones y costos de computadora, redes y equipos en general.',
    ],
  ),
  Carrera(
    nombre: 'Tecnicatura Superior en Marketing Digital',
    duracion: '2 y 1/2 años',
    intro:
        'En el contexto actual, el marketing digital se ha consolidado como una disciplina fundamental para el éxito empresarial en un mundo cada vez más conectado y competitivo. La transformación digital ha modificado radicalmente las estrategias de comunicación y comercialización, exigiendo nuevas habilidades y conocimientos especializados. La propuesta formativa de la carrera está diseñada para enfrentar los desafíos del entorno digital, combinando fundamentos teóricos con habilidades prácticas. Los estudiantes adquirirán conocimientos profundos sobre estrategias de marketing, herramientas digitales y análisis de datos, preparados para innovar y liderar en un campo que evoluciona rápidamente.\n\nLa Tecnicatura Superior en Marketing Digital del Instituto de Enseñanza Superior N° 6017 Prof. Amadeo R. Sirolli responde a una demanda creciente en el mercado laboral, capacitando a los futuros profesionales para afrontar con éxito los retos y oportunidades del marketing en la era digital.',
    objetivos: [
      'Desarrollar competencias técnicas y estratégicas para capacitar a los estudiantes en el diseño y ejecución de estrategias de marketing digital, abarcando desde la creación de campañas publicitarias hasta la gestión de redes sociales y análisis de resultados.',
      'Promover que los estudiantes puedan adaptarse a los cambios constantes en el marketing digital y fomentar su capacidad para innovar y aplicar nuevas técnicas y estrategias.',
      'Desarrollar habilidades comunicacionales y creativas fortaleciendo las habilidades de comunicación y creatividad necesarias para la creación de contenidos y la gestión de campañas que capturen la atención del público objetivo.',
      'Facilitar la inserción laboral y la gestión del emprendimiento de modo que los estudiantes puedan insertarse exitosamente en el mercado laboral o desarrollar sus propias iniciativas empresariales en el ámbito digital.',
    ],
  ),
  Carrera(
    nombre: 'Profesorado de Educación Secundaria en Lengua y Literatura',
    duracion: '4 Años',
    intro:
        'En la actualidad uno de los desafíos que presenta la Formación Docente Inicial para los Profesorados de Educación Secundaria es la necesidad de resignificar la profesión docente en el marco de las nuevas demandas del nivel y de las nuevas culturas juveniles.',
    objetivos: [
      'Contribuir al fortalecimiento de la Educación Secundaria de nuestra provincia, entendida ésta como una Unidad Pedagógica y como un factor estratégico para garantizar la equidad y la inclusión social, a través de la Formación Inicial de Profesores de Educación Secundaria en las diversas disciplinas.',
      'Preparar profesionales capaces de enseñar, generar y transmitir los conocimientos y valores necesarios para la formación integral de las personas, el desarrollo nacional y la construcción de una sociedad más justa.',
      'Promover a la construcción de una identidad docente basada en la autonomía profesional, el vínculo con la cultura y la sociedad contemporánea, el trabajo en equipo, el compromiso con la igualdad y la confianza en las posibilidades de aprendizaje de los/as alumnos/as.',
      'Favorecer el análisis y la reflexión sobre las trayectorias formativas y las condiciones de construcción de una identidad profesional.',
      'Analizar la práctica cotidiana incorporando las dimensiones siempre particulares del contexto de la práctica tanto a nivel organizacional como del aula, en vistas a la mejora continua de la enseñanza en el nivel secundario.',
      'Planificar, conducir y evaluar procesos de enseñanza y aprendizaje en las áreas de Lengua, Literatura y en todos los campos de formación que le competen tanto en la educación formal como no formal.',
      'Generar nuevos conocimientos sobre la enseñanza de la Lengua y la Literatura desde perspectivas innovadoras y democráticas logrando una reflexión e innovación permanente de la propia práctica.',
      'Asesorar en lo relativo a los aspectos teóricos y metodológicos concernientes a la enseñanza de la Lengua y la Literatura y ámbitos de su incumbencia en la educación formal, no formal.',
      'Brindar asesoramiento pedagógico, profesional y técnico a instituciones y organismos oficiales y privados en los ámbitos de su especificidad.',
    ],
  ),
];

const enlacesSuperiores = <List<String>>[
  ['ARGENTINA', 'https://www.argentina.gob.ar/'],
  ['CEDOC', 'https://cedoc.infd.edu.ar/'],
  ['RED INFoD', 'https://red.infd.edu.ar/'],
  ['MAPA', 'https://mapa.infd.edu.ar/'],
  ['BIBLIOTECA', 'https://red.infd.edu.ar/biblioteca-nuestra-escuela/'],
  ['VIDEOTUTORIALES', 'https://red.infd.edu.ar/video-tutoriales-del-campus/'],
];

const historiaParrafos = <String>[
  '**En los años 1984-85** se produce en el ámbito de política educativa provincial un proceso de expansión de la enseñanza a Nivel Superior no Universitaria, creándose en consecuencia un conjunto de Institutos de Formación Docente en distintos lugares, en especial, en el interior de la Provincia. En nuestro Departamento, atendiendo a razones políticas y a necesidades expresadas por vecinos del mismo, se solicita la creación del Instituto. Con el objetivo de lograr la formación de docentes para cubrir la demanda en el nivel secundario y primario. Sus actividades académicas se inician el veintisiete de marzo de mil novecientos ochenta y cinco con dos carreras: Profesorado para la Enseñanza Primaria con Orientación Rural (3 divisiones) y Profesorado de Matemática y Física (2 divisiones). Funcionó en el local de la Escuela Primaria N° 839 “Capitán de Fragata Julio Gómez Roca” en turno vespertino. Su Rectora fue la Prof. Teresita Sosa. La implementación de la primera carrera mencionada partía de la necesidad de formar docentes para áreas rurales, atendiendo a las características del medio. En el que, de 28 escuelas primarias en el Departamento, el 65% era de personal único y/o plurigrado. Respecto a la del Profesorado de Matemática y Física, un factor determinante en la elección de la orientación fue el hecho que la gran mayoría de los docentes de los distintos establecimientos secundarios del medio no poseían título docente. Las mencionadas carreras abrieron su inscripción al medio por cuatro años consecutivos para el primer caso, y dos años consecutivos con modificatorias para el segundo. De estas carreras se graduaron:',
  '• **39 (treinta y nueve) PROFESORES DE MATEMÁTICA Y FÍSICA.**',
  '• **120 (ciento veinte) PROFESORES PARA LA ENSEÑANZA PRIMARIA CON ORIENTACIÓN RURAL.**',
  'Por **Resolución Ministerial N° 1.094/85** del veintidós de julio de mil novecientos ochenta y cinco la entonces Dirección General de Enseñanza Superior, le asigna al establecimiento el nombre de: “INSTITUTO DE ENSEÑANZA SUPERIOR GENERAL GÜEMES”. El logotipo que nos identifica y se usa en la actualidad fue diseñado por alumnos del Profesorado de Matemática y Física. En el año 1986, siendo insuficiente la infraestructura de la escuela donde funcionaba, se realizan gestiones desde la Institución para trasladarse a otra escuela primaria, la N° 677 “Hilario Ascasubi”, que si bien desde su capacidad edilicia era adecuada, no lo era su ubicación geográfica respecto al acceso a ella de docentes, alumnos y otros miembros del terciario. También en ese año se comienza con una de las variables de gran incidencia en lo referente al aspecto académico. La modificación del diseño curricular del Profesorado para la Enseñanza Primaria con Orientación Rural implicó un Plan de Transición R.M. 843/87.',
  'En **marzo de 1987**, por renuncia de la Profesora Teresita Sosa, asume como Rectora la Ingeniera Silvia Garay. En 1989, por R.M. 1.341/89 y a instancias del entonces Senador del Departamento Sr. Héctor Canto se impuso al Instituto el nombre de INSTITUTO DE ENSEÑANZA SUPERIOR PROF. AMADEO R. SIROLLI, quien fuera en vida un precursor de la U.N.Sa. y creador de establecimientos educacionales. En ese año (1989) se cierra la inscripción a la matrícula del Prof. de Matemática y Física. A partir de **1990**, la función directiva es acompañada por la Prof. Marta Elena Pastrana como Coordinadora del Instituto. En el mismo año se crea la carrera de Prof. de Geografía (R. M. 955/90), la que registra inscripciones promocionales durante cuatro periodos con una interrupción en la inscripción a primer año en 1992. Sin embargo, una variable que influyó enormemente en el desgranamiento fue el desfasaje del inicio de los periodos lectivos 1990 y 1991 al comenzar en Agosto y terminar en Junio, normalizándose el calendario escolar recién durante 1993 y 1994.',
  'La política educativa del momento impulsada por la Dirección General de Enseñanza Superior, tuvo como ejes fundamentales el reciclaje de carreras y la incorporación de la formación técnica en el Nivel Superior. Es por ello, que a partir de 1991 se sucedieron en forma simultánea y sistemática hasta la actualidad carreras de formación docente y tecnicaturas. Las que registraron en su mayoría aperturas de una única promoción. La inclusión de la formación técnica–profesional modificó la tradición de ser solamente un Instituto de Formación Docente, con características distintas paulatinamente reconfiguraron las condiciones materiales y las subjetividades de los miembros de la institución. **En 1991** se implementa el Prof. de Lengua y Literatura por única vez. La razón de esta carrera fue la falta de docentes titulados en el medio, cuya carencia llevaba a cubrir horas cátedras con docentes de Nivel Primario en el ejercicio de Nivel Secundario. La imposibilidad de reapertura por un periodo más prolongado impidió realizar las modificaciones y mejoramientos de la propuesta. Durante el mismo año se crea la primera carrera de formación técnica: Técnico Superior en Higiene y Seguridad en el Trabajo, como única experiencia en la provincia de Salta. El diseño curricular de la misma fue elaborado y modificado por la comunidad educativa (docentes y alumnos), la que se implementó por ese único periodo lectivo. Se graduaron 15 (quince) alumnos, los cuales tuvieron una completa inserción laboral en diferentes industrias locales y de otras provincias. Paralelamente se cierra la inscripción al Prof. para la Enseñanza Primaria con Orientación Regional.',
  'En **el período lectivo 1992** se implementa la carrera de Profesorado de Jardín de Infantes para responder a las demandas de formación de docentes del nivel en la zona de influencia del Instituto. En el mismo año también inicia la Tecnicatura Técnico Superior Educador Sanitario (R.M. 523/93) cuyo Plan de Estudios inicial es modificado durante el año 1993 en el que vuelve a registrarse inscripciones a 1er. año. Así es que **en el año 1994**, en el marco de la Transformación Educativa, se realizan nuevas propuestas de diseños curriculares elaboradas por docentes de las carreras: Profesorado de Geografía y Profesorado de Jardín de Infantes. Estas propuestas mejoradas fueron retomadas en el año 1995. Nunca se obtuvo respuesta de análisis (positivo o negativo) desde Secretaría Técnica de la Dirección General de Educación Superior. En el mismo año se elaboró un Proyecto para el Profesorado de Educación para la Salud, como una opción a la formación docente de los egresados de la tecnicatura. Esta fue la única propuesta que recibió respuesta negativa desde Secretaría Técnica de la Dirección General de Educación Superior. En el **período 1995**, se cambia el Plan de Estudio de la carrera de Geografía, pasando a ser el Profesorado en Geografía (R.M. 531/93) y se implementó por única vez.',
  'En **1996** se crea por única vez Técnico Superior en Comunicaciones Sociales con un plan de estudios de 4 (cuatro) años de duración. Continuó dictándose en 1997, pero con un nuevo diseño curricular, con 3 (tres) años de duración. También en **1997** se inicia la carrera de Técnico Superior en Comercio Exterior, implementada por la posible instalación de la Zona Franca en General Güemes, del Parque Industrial, etc. Este plan también se modificó y en la modificatoria estuvo involucrada la Coordinación de la carrera. En el mes de abril de 1996 el Instituto se traslada al edificio que comparte con el Colegio Secundario Dr. Mariano Moreno. Edilicia y geográficamente este tiene ventajas respecto a la Escuela Ascasubi donde funcionaba anteriormente. De lo enunciado hasta aquí es menester destacar la “notable inconstancia” de la implementación de carreras que signan una característica histórica de nuestro Instituto, que construye una debilidad estructural. En el año 1997, a solicitud de la Dirección de Educación Superior, se eleva la propuesta de un nuevo diseño curricular para el Profesorado de Educación Inicial elaborado por docentes de las distintas áreas del Profesorado de Jardín de Infantes, cuya inscripción se registra por única vez en ese periodo lectivo. Dicha propuesta se presenta a discusión con distintas instituciones de Formación en el Nivel (estatales y privados), lo que lleva a concretizarlo en una propuesta mejorada que se implementa durante 1997 por Disposición 210/97.',
  'En **1.998** se implementa nuevamente el Profesorado de Educación Inicial con una nueva modificatoria (Disposición. N° 117/98) y en 1.999 vuelve a modificarse el plan (Disposición. 45/99) para el 1er. Año y Disposición 66/99 para el 2do. y 3er. Año Transición, estas modificaciones se realizan en función de las adecuaciones requeridas por la Comisión. En el **año 2.000** se implementa dos nuevas carreras: Técnico Superior en Diseño Propagandístico, Gráfico y Publicitario y Técnico Superior en Gestión de Organización con Orientación en PYMES, aunque con amplía demanda, razón por la cual se debe fijar cupos debido a la imposibilidad de atender a una gran población estudiantil, ya que las aulas no tienen capacidad para incluir tantos alumnos.',
];

class Novedad {
  final String titulo, fecha, resumen;
  const Novedad(this.titulo, this.fecha, this.resumen);
}

const novedadesInfod = <Novedad>[
  Novedad(
    'Nuevo curso virtual de astronomía para docentes',
    '16 noviembre, 2026',
    'El Ministerio de Capital Humano, a través del Instituto Superior de Formación Docente (INFoD) de la Secretaría de Educación, presenta...',
  ),
  Novedad(
    'Convocatoria abierta para publicación en dossier sobre formación docente en el MERCOSUR',
    '16 noviembre, 2026',
    'El equipo de Cooperación Internacional del Instituto Nacional de Formación Docente (INFoD) hace extensiva la invitación de la Comisión de...',
  ),
  Novedad(
    'Invitación a coloquio sobre formación docente en el MERCOSUR',
    '27 octubre, 2026',
    'El equipo de Cooperación Internacional del Instituto Nacional de Formación Docente (INFoD) hace extensiva la invitación del Consejo de Formación...',
  ),
];

// ───────────────────────── WIDGETS COMUNES ─────────────────────────

/// Texto con **negrita** simple.
Widget textoRico(String t, {TextStyle? style}) {
  final base =
      style ??
      const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87);
  final partes = t.split('**');
  return RichText(
    textAlign: TextAlign.justify,
    text: TextSpan(
      style: base,
      children: [
        for (var i = 0; i < partes.length; i++)
          TextSpan(
            text: partes[i],
            style: i.isOdd
                ? const TextStyle(fontWeight: FontWeight.bold)
                : null,
          ),
      ],
    ),
  );
}

void ir(BuildContext c, Widget p) =>
    Navigator.of(c).push(MaterialPageRoute(builder: (_) => p));

/// Franja de enlaces superiores (única parte que abre enlaces externos).
class EnlacesSuperiores extends StatelessWidget {
  const EnlacesSuperiores({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      decoration: const BoxDecoration(
        color: kAzulOscuro,
        border: Border(bottom: BorderSide(color: kNaranja, width: 2)),
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        children: [
          for (final e in enlacesSuperiores)
            TextButton(
              onPressed: () => abrir(e[1]),
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 10),
              ),
              child: Text(
                e[0],
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

PreferredSizeWidget barra(String titulo) => AppBar(
  title: Text(
    titulo,
    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
  ),
  bottom: PreferredSize(
    preferredSize: const Size.fromHeight(4),
    child: Container(height: 4, color: kNaranja),
  ),
);

class Pantalla extends StatelessWidget {
  final String titulo;
  final List<Widget> hijos;
  const Pantalla({super.key, required this.titulo, required this.hijos});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barra(titulo),
      body: Column(
        children: [
          const EnlacesSuperiores(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...hijos,
                const SizedBox(height: 16),
                const PieDatos(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Titulo extends StatelessWidget {
  final String texto;
  const Titulo(this.texto, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12, top: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 5,
          height: 24,
          margin: const EdgeInsets.only(right: 10, top: 1),
          decoration: BoxDecoration(
            color: kNaranja,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        Expanded(
          child: Text(
            texto.toUpperCase(),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: kAzulOscuro,
              height: 1.25,
            ),
          ),
        ),
      ],
    ),
  );
}

class Bloque extends StatelessWidget {
  final String? titulo;
  final Widget child;
  const Bloque({super.key, this.titulo, required this.child});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: const Color(0xFFDDE5F0)),
    ),
    clipBehavior: Clip.antiAlias,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(height: 3, color: kNaranja),
        Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (titulo != null) ...[
                Text(
                  titulo!,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: kAzul,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 8),
              ],
              child,
            ],
          ),
        ),
      ],
    ),
  );
}

class Boton extends StatelessWidget {
  final String texto;
  final IconData icono;
  final VoidCallback onTap;
  const Boton(this.texto, this.icono, this.onTap, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: kNaranja,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onTap,
        icon: Icon(icono, size: 18),
        label: Text(texto, style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
    ),
  );
}

class PieDatos extends StatelessWidget {
  const PieDatos({super.key});
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        color: kAzulOscuro,
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 4,
              width: double.infinity,
              child: ColoredBox(color: kNaranja),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Datos Institucionales',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 8),
                  _Dato(
                    Icons.location_on,
                    'Sede Central: Sarmiento 351 - General Güemes – Salta\nCódigo Postal A4430',
                  ),
                  _Dato(Icons.phone, 'Tel.: (+549 387) 4912435'),
                  _Dato(
                    Icons.email,
                    'E-mail: mesadeentradaies6017@sirolli.edu.ar',
                  ),
                  _Dato(
                    Icons.schedule,
                    'Horario de Atención: 18:30 a 23:00 hs',
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Escuela Suite - Powered by Educativa',
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  final IconData icono;
  final String texto;
  const _Dato(this.icono, this.texto);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icono, size: 16, color: kNaranja),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            texto,
            style: const TextStyle(color: Colors.white, fontSize: 13.5),
          ),
        ),
      ],
    ),
  );
}

// ───────────────────────── INICIO ─────────────────────────

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: barra('IES Nº 6017 "Prof. Amadeo R. Sirolli"'),
      drawer: const MenuLateral(),
      body: Column(
        children: [
          const EnlacesSuperiores(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 20),
              children: [
                const _Banner(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _Acceso(
                              'HISTORIA',
                              Icons.history_edu,
                              false,
                              () => ir(context, const HistoriaPage()),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _Acceso(
                              'CARRERAS',
                              Icons.school,
                              true,
                              () => ir(context, const CarrerasPage()),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _Acceso(
                              'OFERTA 2026',
                              Icons.fact_check,
                              true,
                              () => ir(context, const OfertaPage()),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _Acceso(
                              'CONTACTO',
                              Icons.location_city,
                              false,
                              () =>
                                  ir(context, const DatosInstitucionalesPage()),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      const Titulo('Carreras'),
                    ],
                  ),
                ),
                SizedBox(
                  height: 138,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [for (final c in carreras) _TarjetaCarrera(c)],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 22, 16, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Titulo('Novedades del INFoD'),
                      for (final n in novedadesInfod)
                        Bloque(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                n.titulo,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: kAzul,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.event,
                                    size: 14,
                                    color: kNaranja,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    n.fecha,
                                    style: const TextStyle(
                                      color: Colors.black54,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                n.resumen,
                                style: const TextStyle(height: 1.4),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 8),
                      const PieDatos(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [kAzulOscuro, kAzul],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          Positioned(
            right: -50,
            top: -50,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kNaranja.withOpacity(0.92),
              ),
            ),
          ),
          Positioned(
            right: 40,
            bottom: -60,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.10),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.school, color: kAzul, size: 28),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Instituto de Enseñanza\nSuperior Nº 6017',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  '"Profesor Amadeo R. Sirolli"',
                  style: TextStyle(
                    color: Color(0xFFFFD9A8),
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Acceso extends StatelessWidget {
  final String texto;
  final IconData icono;
  final bool naranja;
  final VoidCallback onTap;
  const _Acceso(this.texto, this.icono, this.naranja, this.onTap);
  @override
  Widget build(BuildContext context) => Material(
    color: naranja ? kNaranjaClaro : kCeleste,
    borderRadius: BorderRadius.circular(14),
    child: InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Column(
          children: [
            Icon(icono, color: naranja ? kNaranja : kAzul, size: 32),
            const SizedBox(height: 8),
            Text(
              texto,
              style: const TextStyle(
                color: kAzulOscuro,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _TarjetaCarrera extends StatelessWidget {
  final Carrera c;
  const _TarjetaCarrera(this.c);
  @override
  Widget build(BuildContext context) {
    final docente = c.nombre.startsWith('Profesorado');
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFDDE5F0)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => ir(context, CarreraPage(carrera: c)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 4, color: docente ? kAzul : kNaranja),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    docente ? Icons.auto_stories : Icons.build_circle,
                    color: docente ? kAzul : kNaranja,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    c.nombre,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                      height: 1.25,
                      color: kAzulOscuro,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    c.duracion,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────── MENÚ LATERAL ─────────────────────────

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  void _push(BuildContext c, Widget p) {
    Navigator.pop(c); // cierra el drawer
    ir(c, p);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 56, 16, 16),
            decoration: const BoxDecoration(
              color: kAzul,
              border: Border(bottom: BorderSide(color: kNaranja, width: 4)),
            ),
            child: const Text(
              'Instituto de Enseñanza Superior Nº 6017\n"Profesor Amadeo R. Sirolli"',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: kNaranja),
            title: const Text('INICIO'),
            onTap: () => Navigator.pop(context),
          ),
          ExpansionTile(
            leading: const Icon(Icons.account_balance, color: kNaranja),
            title: const Text('Institucional'),
            children: [
              _Sub('Historia', () => _push(context, const HistoriaPage())),
              _Sub(
                'Datos Institucionales',
                () => _push(context, const DatosInstitucionalesPage()),
              ),
            ],
          ),
          ExpansionTile(
            leading: const Icon(Icons.how_to_reg, color: kNaranja),
            title: const Text('Ingresantes'),
            children: [
              _Sub(
                'Oferta Académica 2026',
                () => _push(context, const OfertaPage()),
              ),
            ],
          ),
          ExpansionTile(
            leading: const Icon(Icons.school, color: kNaranja),
            title: const Text('Carreras'),
            children: [
              for (final c in carreras)
                _Sub(
                  _nombreCorto(c),
                  () => _push(context, CarreraPage(carrera: c)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

String _nombreCorto(Carrera c) {
  final n = c.nombre;
  if (n.contains('Análisis de Sistemas'))
    return 'Tec. Sup. en Analista en Sistemas';
  return n
      .replaceFirst('Profesorado de Educación Secundaria', 'Prof. de Ed. Sec.')
      .replaceFirst('Profesorado de Educación', 'Prof. de Ed.')
      .replaceFirst('Tecnicatura Superior', 'Tec. Sup.');
}

class _Sub extends StatelessWidget {
  final String texto;
  final VoidCallback onTap;
  const _Sub(this.texto, this.onTap);
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.only(left: 36, right: 16),
    dense: true,
    title: Text(texto),
    onTap: onTap,
  );
}

// ───────────────────────── INSTITUCIONAL ─────────────────────────

class HistoriaPage extends StatelessWidget {
  const HistoriaPage({super.key});
  @override
  Widget build(BuildContext context) => Pantalla(
    titulo: 'Historia',
    hijos: [
      const Titulo('Historia'),
      for (final p in historiaParrafos)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: textoRico(p),
        ),
    ],
  );
}

class DatosInstitucionalesPage extends StatelessWidget {
  const DatosInstitucionalesPage({super.key});
  @override
  Widget build(BuildContext context) => Pantalla(
    titulo: 'Datos Institucionales',
    hijos: [
      const Titulo('Datos Institucionales'),
      const Bloque(
        titulo: 'Sede',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Horario de Atención: 19 a 23hs',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            _DatoClaro(
              Icons.location_on,
              'Sarmiento 351, Gral. Güemes, Salta – CP A4430',
            ),
            _DatoClaro(Icons.email, 'iesarsirolli6017@sirolli.edu.ar'),
          ],
        ),
      ),
      const Bloque(
        titulo: 'Anexo',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Horario de Atención: 19 a 23hs',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            _DatoClaro(Icons.location_on, 'República de Siria S/N'),
            _DatoClaro(Icons.email, 'anexosirolli6017@gmail.com'),
          ],
        ),
      ),
      Bloque(
        titulo: 'Ubicación de Sede',
        child: textoRico(
          'El I.E.S. N° 6017 “Prof. Amadeo R. Sirolli” representa la única oferta educativa en el nivel Superior No Universitario estatal que ofrece el Departamento de Gral. Güemes. Ubicado en la zona céntrica de la ciudad de Gral. Güemes, comparte edificio con el Colegio Secundario Nº5085 a 3 cuadras de la Terminal de ómnibus. En este sentido, debe destacarse como positiva la ubicación geográfica que tiene esta Institución, ya que la misma permite el acceso rápido del personal docente y alumnos que viajan desde otros puntos de la provincia, para concurrir a clases todo el año lectivo.',
        ),
      ),
      Boton(
        'Ver ubicación en el mapa',
        Icons.map,
        () => abrir(
          'https://www.google.com/maps/search/?api=1&query=-24.671372,-65.049834',
        ),
      ),
    ],
  );
}

class _DatoClaro extends StatelessWidget {
  final IconData icono;
  final String texto;
  const _DatoClaro(this.icono, this.texto);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Icon(icono, size: 18, color: kNaranja),
        const SizedBox(width: 10),
        Expanded(child: Text(texto)),
      ],
    ),
  );
}

// ───────────────────────── INGRESANTES / CARRERAS ─────────────────────────

Widget _filaCarrera(BuildContext context, Carrera c) {
  final docente = c.nombre.startsWith('Profesorado');
  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFDDE5F0)),
    ),
    clipBehavior: Clip.antiAlias,
    child: IntrinsicHeight(
      child: Row(
        children: [
          Container(width: 5, color: docente ? kAzul : kNaranja),
          Expanded(
            child: ListTile(
              leading: Icon(
                docente ? Icons.auto_stories : Icons.build_circle,
                color: docente ? kAzul : kNaranja,
              ),
              title: Text(
                c.nombre,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              subtitle: Text('Duración: ${c.duracion}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => ir(context, CarreraPage(carrera: c)),
            ),
          ),
        ],
      ),
    ),
  );
}

class OfertaPage extends StatelessWidget {
  const OfertaPage({super.key});
  @override
  Widget build(BuildContext context) => Pantalla(
    titulo: 'Oferta Académica 2026',
    hijos: [
      const Titulo('Oferta Académica 2026'),
      for (final c in carreras) _filaCarrera(context, c),
    ],
  );
}

class CarrerasPage extends StatelessWidget {
  const CarrerasPage({super.key});
  @override
  Widget build(BuildContext context) => Pantalla(
    titulo: 'Carreras',
    hijos: [
      const Titulo('Carreras'),
      for (final c in carreras) _filaCarrera(context, c),
    ],
  );
}

Widget _vinetas(List<String> items) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    for (final o in items)
      Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 7, right: 8),
              child: Icon(Icons.circle, size: 7, color: kNaranja),
            ),
            Expanded(child: textoRico(o)),
          ],
        ),
      ),
  ],
);

class CarreraPage extends StatelessWidget {
  final Carrera carrera;
  const CarreraPage({super.key, required this.carrera});

  @override
  Widget build(BuildContext context) {
    final c = carrera;
    return Pantalla(
      titulo: _nombreCorto(c),
      hijos: [
        Titulo(c.nombre),
        Bloque(
          titulo: 'Duración de la Carrera',
          child: Text(c.duracion, style: const TextStyle(fontSize: 15)),
        ),
        if (c.titulo != null)
          Bloque(
            titulo: 'Título',
            child: Text(c.titulo!, style: const TextStyle(height: 1.4)),
          ),
        if (c.intro != null)
          Bloque(
            titulo: 'Introducción',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final p in c.intro!.split('\n\n'))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: textoRico(p),
                  ),
              ],
            ),
          ),
        if (c.objetivos.isNotEmpty)
          Bloque(
            titulo: 'Objetivos de la Formación',
            child: _vinetas(c.objetivos),
          ),
        if (c.areaOcupacional.isNotEmpty)
          Bloque(
            titulo: 'Área Ocupacional',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'El Técnico Superior en Electrónica puede desempeñar sus tareas en distintos ámbitos laborales:',
                  style: TextStyle(height: 1.4),
                ),
                const SizedBox(height: 8),
                _vinetas(c.areaOcupacional),
              ],
            ),
          ),
      ],
    );
  }
}
