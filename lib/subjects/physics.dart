import '../models/question.dart';

List<Question> physicsQuestions = [
  Question(
    questionText:
        "What is the least possible error encountered when taking measurement with a meter rule?",
    options: ["0.1 mm", "1.0 mm", "0.5 mm", "0.2 mm"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.5 mm  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A quantity which requires magnitude and direction to be specified is",
    options: ["Temperature", "Distance", "Displacement", "Mass"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "I Electrical potential, II Torque, III Kinetic Energy, IV Momentum. Which of the quantities listed are vectors?",
    options: ["II and IV", "I and II", "I and III", "II and III"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "Which type of motion do the wheels of a moving car undergo?",
    options: [
      "Vibratory and translational motion",
      "Random and translational motion",
      "Rotational and oscillatory motion",
      "Translational and rotational motion"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "A car accelerates uniformly from rest at 3 m/s². Its velocity after traveling a distance of 24 m is",
    options: ["12 m/s", "144 m/s", "72 m/s", "36 m/s"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Kinematic Equation:
  v² = u² + 2as

Given:
  Initial velocity (u) = 0 m/s (assumed from rest)
  Acceleration (a) = 3.0 m/s²
  Distance (s) = 24.0 m

Solution:
  v² = 0² + 2 × 3.0 × 24.0
  v² = 144.0
  v = √144.0

∴ v = 12.0 m/s  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Calculate the escape velocity of a satellite launched from the earth's surface if the radius of the earth is 6.4 × 10⁶ m",
    options: ["25.3 km/s", "4.2 km/s", "4.0 km/s", "11.3 km/s"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 11.3 km/s  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "An object of weight 80 kg on earth is taken to a planet where acceleration due to gravity is one-third of its value on earth. The weight of the object on the planet is",
    options: ["48 N", "12 N", "27 N", "36 N"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 27 N  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "One condition necessary for equilibrium of parallel forces is that the vector sum of the forces is",
    options: ["Average", "Zero", "Negative", "Positive"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "What happens when three coplanar non-parallel forces are in equilibrium?",
    options: [
      "Their lines of action are parallel",
      "Represented in magnitude only",
      "Represented in direction only",
      "Their lines of action meet at a point"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "An object of mass 20 kg is released from a height of 10 m. The kinetic energy just before hitting the ground is",
    options: ["200 J", "4000 J", "2000 J", "500 J"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Potential Energy Formula:
  PE = mgh

Given:
  Mass (m) = 20.0 kg
  Height (h) = 10.0 m
  g = 10 m/s²

Solution:
  PE = 20.0 × 10 × 10.0

∴ PE = 2000.0 J  ✓ (Option C)''',
  ),
  Question(
    questionText: "Energy in atomic nuclei can be used to generate",
    options: [
      "Kinetic energy",
      "Mechanical energy",
      "Electrical energy",
      "Potential energy"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A machine of efficiency 75% lifts a load of 1000 N with velocity ratio 4. Find the effort.",
    options: ["343.32 N", "233.33 N", "333.33 N", "334.33 N"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 333.33 N  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Wheel and axle: Load = 800 N, Effort = 250 N, Radii = 800 mm and 200 mm. Efficiency is",
    options: ["90%", "80%", "85%", "87%"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 80%  ✓ (Option B)''',
  ),
  Question(
    questionText: "Force = 500 N, Area = 0.2 m². Tensile stress is",
    options: [
      "2.5 × 10⁴ N/m²",
      "1.0 × 10² N/m²",
      "1.0 × 10³ N/m²",
      "2.5 × 10³ N/m²"
    ],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.5 × 10³ N/m²  ✓ (Option D)''',
  ),
  Question(
    questionText: "Water droplets on grass in the morning is",
    options: ["Fog", "Hail", "Mist", "Dew"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "Convert 20 K to Celsius",
    options: ["20°C", "293°C", "68°C", "36°C"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 36°C  ✓ (Option D)''',
  ),
  Question(
    questionText: "Equation PaVbTc = constant reduces to Charles Law if",
    options: [
      "a=1, b=1, c=0",
      "a=1, b=0, c=-1",
      "a=0, b=1, c=1",
      "a=0, b=1, c=-1"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "Heat required to raise temperature of a body by 1 K is",
    options: [
      "Heat capacity",
      "Internal energy",
      "Specific heat capacity",
      "Latent heat"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "Melting point equals",
    options: [
      "Vapour pressure",
      "Solidification temperature",
      "Liquidification temperature",
      "Solidification pressure"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Temperature at which air becomes saturated is",
    options: ["Boiling point", "Ice point", "Saturation point", "Dew point"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "Convection in liquids is due to",
    options: [
      "Latent heat",
      "Molecular vibration",
      "Density variation",
      "Expansion"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Wavelength = 15 cm, velocity = 300 m/s. Frequency is",
    options: ["2.0 × 10² Hz", "4.5 × 10³ Hz", "2.0 × 10³ Hz", "4.5 × 10² Hz"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.0 × 10³ Hz  ✓ (Option C)''',
  ),
  Question(
    questionText: "Echo heard after 0.8 s. Distance from hill is",
    options: ["528 m", "66 m", "136 m", "264 m"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 136 m  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Object distance = 10 m, camera length = 25 cm. Magnification is",
    options: ["2.5 × 10²", "2.5 × 10⁻²", "2.5 × 10⁻¹", "2.5 × 10¹"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.5 × 10⁻²  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "Concave mirror: f = 2 cm, object distance = 8 cm. Image distance is",
    options: ["2.7 cm", "2.0 cm", "2.3 cm", "2.5 cm"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.7 cm  ✓ (Option A)''',
  ),
  Question(
    questionText: "Microscope lenses focal lengths are",
    options: ["Infinity", "Long", "Short", "Same"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Final image in telescope is at",
    options: ["Infinity", "Focus", "Radius", "Near point"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "Negative rod near positive electroscope → leaf",
    options: ["Same", "Collapses", "Collapses then diverges", "Diverges"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "Charge in 0.1 F capacitor at 10 V",
    options: ["1 C", "5 C", "4 C", "2 C"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1 C  ✓ (Option A)''',
  ),
  Question(
    questionText: "Maximum power transfer occurs when",
    options: [
      "External resistance is twice internal",
      "External resistance equals internal",
      "External greater",
      "External less"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Find resistivity of wire (data given)",
    options: ["5.3 × 10⁻⁷", "3.0 × 10⁻⁵", "1.2 × 10⁻⁶", "3.2 × 10⁻⁶"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1.2 × 10⁻⁶  ✓ (Option C)''',
  ),
  Question(
    questionText: "Resistance reduces from 200Ω to 120Ω when",
    options: [
      "300Ω in parallel",
      "80Ω in series",
      "150Ω in parallel",
      "240Ω in series"
    ],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 300Ω in parallel  ✓ (Option A)''',
  ),
  Question(
    questionText: "Electrical energy unit used by PHCN",
    options: ["W", "kWh", "Wh", "J"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Best method to demagnetize steel",
    options: ["Hammering", "Heating", "Rough handling", "Solenoid method"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "Angle of dip at equator",
    options: ["360°", "0°", "90°", "180°"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Beta decay changes atomic number by",
    options: ["No change", "-1", "+1", "0"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Mass of copper deposited (electrolysis)",
    options: ["2.9 × 10⁵ kg", "9.5 × 10⁻⁷ kg", "9.5 × 10⁻³ kg", "2.9 × 10⁴ kg"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Gas producing pink light in discharge tube",
    options: ["Mercury", "Argon", "Air", "Neon"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "Common emitter output is through",
    options: ["Resistor", "Base", "Collector", "Emitter"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Decay emits",
    options: ["2 alpha + 2 beta", "Alpha", "Beta", "Alpha + beta"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "Reaction type",
    options: ["Ionization", "Fusion", "Fission", "Chain"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Volume expansion problem (glass bottle)",
    options: ["20016.2 cm³", "20005.4 cm³", "20008.1 cm³", "20013.5 cm³"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Which of the following is a scalar quantity?",
    options: ["Velocity", "Acceleration", "Speed", "Force"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The S.I. unit of pressure is",
    options: ["Newton", "Pascal", "Joule", "Watt"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A body moves with uniform velocity. This means that",
    options: [
      "Its acceleration is increasing",
      "Its velocity is constant",
      "Its speed is changing",
      "It is at rest"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The time taken for one complete oscillation is called",
    options: ["Frequency", "Amplitude", "Period", "Wavelength"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Which instrument is used to measure electric current?",
    options: ["Voltmeter", "Ammeter", "Ohmmeter", "Galvanometer"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A force of 20 N acts on a body of mass 5 kg. The acceleration produced is",
    options: ["4 m/s²", "10 m/s²", "25 m/s²", "100 m/s²"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4 m/s²  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "The energy possessed by a body due to its position is called",
    options: [
      "Kinetic energy",
      "Mechanical energy",
      "Potential energy",
      "Heat energy"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Which of the following waves can travel through a vacuum?",
    options: ["Sound waves", "Water waves", "Light waves", "Seismic waves"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The frequency of a wave is 50 Hz. Its period is",
    options: ["0.02 s", "2 s", "50 s", "0.5 s"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.02 s  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "The process by which heat is transferred in fluids is called",
    options: ["Conduction", "Convection", "Radiation", "Reflection"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A body of mass 2 kg is lifted to a height of 5 m. (g = 10 m/s²). Its potential energy is",
    options: ["10 J", "50 J", "100 J", "25 J"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Potential Energy Formula:
  PE = mgh

Given:
  Mass (m) = 2.0 kg
  Height (h) = 5.0 m
  g = 10 m/s²

Solution:
  PE = 2.0 × 10 × 5.0

∴ PE = 100.0 J  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Which law states that action and reaction are equal and opposite?",
    options: [
      "Newton’s First Law",
      "Newton’s Second Law",
      "Newton’s Third Law",
      "Law of Gravitation"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The unit of power is",
    options: ["Joule", "Watt", "Newton", "Pascal"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The refractive index of a medium is defined as",
    options: [
      "Speed in medium / speed in vacuum",
      "Speed in vacuum / speed in medium",
      "Density / volume",
      "Frequency / wavelength"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A convex lens is used for",
    options: [
      "Converging light rays",
      "Diverging light rays",
      "Reflecting light",
      "Absorbing light"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "Which of the following is NOT a form of energy?",
    options: ["Heat", "Light", "Force", "Electrical"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The resistance of a conductor depends on",
    options: [
      "Length only",
      "Area only",
      "Material only",
      "Length, area, and material"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "A transformer works on the principle of",
    options: [
      "Electrostatics",
      "Electromagnetic induction",
      "Magnetism",
      "Capacitance"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The boiling point of water at standard pressure is",
    options: ["0°C", "50°C", "100°C", "273°C"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 100°C  ✓ (Option C)''',
  ),
  Question(
    questionText: "Which of the following is a vector quantity?",
    options: ["Work", "Energy", "Momentum", "Temperature"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The velocity of light in vacuum is approximately",
    options: ["3 × 10⁸ m/s", "3 × 10⁶ m/s", "3 × 10⁵ m/s", "3 × 10⁷ m/s"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 3 × 10⁸ m/s  ✓ (Option A)''',
  ),
  Question(
    questionText: "A body is said to be in equilibrium when",
    options: [
      "It is moving",
      "Net force is zero",
      "Acceleration is increasing",
      "Speed is maximum"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The image formed by a plane mirror is",
    options: [
      "Real and inverted",
      "Virtual and upright",
      "Real and upright",
      "Virtual and inverted"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The charge of an electron is",
    options: ["Positive", "Negative", "Neutral", "Variable"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Which of the following materials is a good conductor?",
    options: ["Rubber", "Wood", "Copper", "Plastic"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The unit of electric charge is",
    options: ["Volt", "Coulomb", "Ampere", "Ohm"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A body moving in a circle at constant speed experiences",
    options: [
      "No acceleration",
      "Linear acceleration",
      "Centripetal acceleration",
      "Random acceleration"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The slope of a velocity-time graph represents",
    options: ["Distance", "Displacement", "Acceleration", "Speed"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "A machine has efficiency less than 100% because of",
    options: ["Gravity", "Friction", "Energy creation", "Inertia"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = Friction  ✓ (Option B)''',
  ),
  Question(
    questionText: "Which of the following is used to measure temperature?",
    options: ["Barometer", "Thermometer", "Hygrometer", "Ammeter"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The energy required to remove an electron from a metal surface is called",
    options: [
      "Ionization energy",
      "Work function",
      "Activation energy",
      "Binding energy"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The image formed by a concave mirror can be",
    options: [
      "Only virtual",
      "Only real",
      "Both real and virtual",
      "Neither real nor virtual"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Which of the following is a renewable source of energy?",
    options: ["Coal", "Petrol", "Solar", "Natural gas"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The pitch of a sound depends on its",
    options: ["Amplitude", "Frequency", "Speed", "Wavelength"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The unit of frequency is",
    options: ["Hertz", "Watt", "Joule", "Pascal"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "An increase in temperature of a conductor generally",
    options: [
      "Decreases resistance",
      "Increases resistance",
      "Has no effect",
      "Makes resistance zero"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "Which of the following devices converts electrical energy to mechanical energy?",
    options: ["Generator", "Transformer", "Electric motor", "Battery"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The force that opposes motion between two surfaces is",
    options: ["Tension", "Friction", "Gravity", "Upthrust"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The pressure in a liquid increases with",
    options: ["Height", "Density", "Depth", "Temperature"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A ray of light passing from air into glass bends towards the normal due to",
    options: ["Reflection", "Refraction", "Diffraction", "Dispersion"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The total energy of an isolated system remains constant according to",
    options: [
      "Newton’s law",
      "Conservation of energy",
      "Ohm’s law",
      "Boyle’s law"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Which of the following is NOT an electromagnetic wave?",
    options: ["X-rays", "Radio waves", "Sound waves", "Gamma rays"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The S.I. unit of force is",
    options: ["Joule", "Newton", "Watt", "Pascal"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A body falls freely under gravity. Its acceleration is",
    options: ["Zero", "Constant", "Increasing", "Decreasing"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "Which of the following quantities is conserved in elastic collisions?",
    options: ["Temperature", "Momentum", "Speed", "Distance"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The turning effect of a force is called",
    options: ["Pressure", "Torque", "Work", "Energy"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The speed of sound is greatest in",
    options: ["Solids", "Liquids", "Gases", "Vacuum"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "Which instrument measures atmospheric pressure?",
    options: ["Thermometer", "Barometer", "Hydrometer", "Voltmeter"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The function of a fuse in an electrical circuit is to",
    options: [
      "Increase current",
      "Store energy",
      "Protect the circuit",
      "Measure voltage"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Which of the following is an example of a transverse wave?",
    options: ["Sound wave", "Light wave", "Water flow", "Air current"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A car moving at 20 m/s is brought to rest in 5 s. The deceleration is",
    options: ["2 m/s²", "4 m/s²", "5 m/s²", "10 m/s²"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4 m/s²  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A body is projected vertically upward with a velocity of 30 m/s. The maximum height reached (g = 10 m/s²) is",
    options: ["30 m", "45 m", "60 m", "90 m"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 45 m  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "Two forces of 6 N and 8 N act at right angles. Their resultant is",
    options: ["2 N", "10 N", "14 N", "48 N"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 10 N  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A machine lifts a load of 500 N with an effort of 125 N. The mechanical advantage is",
    options: ["2", "3", "4", "5"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4  ✓ (Option C)''',
  ),
  Question(
    questionText: "A body of mass 0.5 kg moving at 10 m/s has kinetic energy",
    options: ["25 J", "50 J", "100 J", "5 J"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 25 J  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "A stone is dropped from a height of 45 m. Time taken to reach the ground (g = 10 m/s²) is",
    options: ["2 s", "3 s", "4 s", "5 s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 3 s  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The pressure exerted by a force of 200 N on an area of 0.5 m² is",
    options: ["100 Pa", "200 Pa", "400 Pa", "800 Pa"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 400 Pa  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A wave travels at 500 m/s with frequency 250 Hz. The wavelength is",
    options: ["0.5 m", "1 m", "2 m", "4 m"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 m  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A convex lens of focal length 10 cm forms an image 30 cm from the lens. The object distance is",
    options: ["15 cm", "20 cm", "25 cm", "30 cm"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 15 cm  ✓ (Option A)''',
  ),
  Question(
    questionText: "The resistance of a wire is doubled when",
    options: [
      "Length is halved",
      "Area is doubled",
      "Length is doubled",
      "Material is unchanged"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A current of 2 A flows through a resistor of 5 Ω. The power dissipated is",
    options: ["10 W", "20 W", "25 W", "40 W"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Ohm's Law:
  V = IR

Given:
  Current (I) = 2.0 A
  Resistance (R) = 5.0 Ω

Solution:
  V = 2.0 × 5.0

∴ V = 10.0 V  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A charge of 6 C passes through a conductor in 3 s. The current is",
    options: ["0.5 A", "2 A", "3 A", "6 A"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 A  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The efficiency of a machine is 60%. If the input work is 200 J, the useful output work is",
    options: ["60 J", "80 J", "120 J", "140 J"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 120 J  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A body of mass 2 kg moving at 5 m/s collides with another of mass 3 kg at rest. Total momentum before collision is",
    options: ["5 kgm/s", "10 kgm/s", "15 kgm/s", "25 kgm/s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 10 kgm/s  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The refractive index of glass is 1.5. If light travels at 3×10⁸ m/s in vacuum, its speed in glass is",
    options: ["1×10⁸ m/s", "1.5×10⁸ m/s", "2×10⁸ m/s", "4.5×10⁸ m/s"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2×10⁸ m/s  ✓ (Option C)''',
  ),
  Question(
    questionText: "The angle of incidence is 30°. The angle of reflection is",
    options: ["0°", "30°", "60°", "90°"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 30°  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A capacitor of capacitance 2 µF is connected to 10 V. The charge stored is",
    options: ["2×10⁻⁵ C", "2×10⁻⁶ C", "2×10⁻⁴ C", "2×10⁻³ C"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2×10⁻⁵ C  ✓ (Option A)''',
  ),
  Question(
    questionText: "A gas expands at constant pressure. This process obeys",
    options: ["Boyle’s law", "Charles’ law", "Ohm’s law", "Hooke’s law"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The unit of magnetic flux is",
    options: ["Tesla", "Weber", "Henry", "Farad"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A body of weight 100 N is immersed in water and experiences an upthrust of 40 N. The apparent weight is",
    options: ["40 N", "60 N", "100 N", "140 N"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 60 N  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A transformer has 100 turns in primary and 20 turns in secondary. It is a",
    options: [
      "Step-up transformer",
      "Step-down transformer",
      "Isolation transformer",
      "Power transformer"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The time period of a wave is 0.01 s. Its frequency is",
    options: ["10 Hz", "50 Hz", "100 Hz", "200 Hz"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 100 Hz  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A force of 10 N moves a body through 5 m in its direction. Work done is",
    options: ["2 J", "10 J", "25 J", "50 J"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 50 J  ✓ (Option D)''',
  ),
  Question(
    questionText: "Which radiation has the highest penetrating power?",
    options: ["Alpha", "Beta", "Gamma", "X-ray"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A body at rest remains at rest unless acted upon by an external force. This is",
    options: [
      "Newton’s first law",
      "Newton’s second law",
      "Newton’s third law",
      "Law of momentum"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A body projected horizontally from a height of 20 m lands 10 m away. The time of flight (g = 10 m/s²) is",
    options: ["1 s", "2 s", "3 s", "4 s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 s  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A force of 50 N stretches a spring by 0.2 m. The spring constant is",
    options: ["10 N/m", "100 N/m", "250 N/m", "500 N/m"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 250 N/m  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A wire of resistance 10 Ω is stretched to twice its original length. The new resistance is",
    options: ["5 Ω", "10 Ω", "20 Ω", "40 Ω"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 40 Ω  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "A ball is thrown vertically upward with speed 20 m/s. The time to return to the point of projection is",
    options: ["1 s", "2 s", "3 s", "4 s"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4 s  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "Two resistors 6 Ω and 3 Ω are connected in parallel. The equivalent resistance is",
    options: ["1 Ω", "2 Ω", "3 Ω", "9 Ω"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 Ω  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A 12 V battery supplies a current of 3 A. The power delivered is",
    options: ["4 W", "12 W", "36 W", "48 W"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 36 W  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "The image formed by a concave mirror at the center of curvature is",
    options: [
      "Virtual and upright",
      "Real and inverted",
      "Virtual and inverted",
      "Real and upright"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A body moving with uniform circular motion has",
    options: [
      "Constant velocity",
      "Zero acceleration",
      "Changing direction of velocity",
      "Constant displacement"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The latent heat of vaporization is the heat required to",
    options: [
      "Change solid to liquid",
      "Change liquid to gas",
      "Raise temperature",
      "Lower temperature"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A body of mass 1 kg is dropped from rest. Its velocity after 2 s (g = 10 m/s²) is",
    options: ["10 m/s", "15 m/s", "20 m/s", "25 m/s"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 20 m/s  ✓ (Option C)''',
  ),
  Question(
    questionText: "The ratio of output power to input power is called",
    options: ["Efficiency", "Velocity ratio", "Mechanical advantage", "Work"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "A wave travels 300 m in 2 s. Its speed is",
    options: ["100 m/s", "150 m/s", "200 m/s", "600 m/s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 150 m/s  ✓ (Option B)''',
  ),
  Question(
    questionText: "A lens has power 5 D. Its focal length is",
    options: ["0.2 m", "0.5 m", "5 m", "10 m"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.2 m  ✓ (Option A)''',
  ),
  Question(
    questionText: "The energy stored in a capacitor is",
    options: ["CV", "½CV²", "V²/C", "C/V"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A body of mass 4 kg experiences a force of 8 N. Its acceleration is",
    options: ["0.5 m/s²", "2 m/s²", "4 m/s²", "8 m/s²"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 m/s²  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The specific heat capacity of a substance is the heat required to raise",
    options: [
      "Any mass by 1°C",
      "Unit mass by 1°C",
      "Unit volume by 1°C",
      "Whole body by 1°C"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Which of the following obeys Ohm’s law?",
    options: [
      "Diode",
      "Filament lamp",
      "Metallic conductor at constant temperature",
      "Thermistor"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A force acts over a short time to produce a large change in momentum. This is",
    options: ["Pressure", "Impulse", "Work", "Power"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A radioactive substance has half-life of 10 days. After 30 days, the fraction remaining is",
    options: ["1/2", "1/4", "1/8", "1/16"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1/8  ✓ (Option C)''',
  ),
  Question(
    questionText: "A body floats in water when",
    options: [
      "Weight > upthrust",
      "Weight < upthrust",
      "Weight = upthrust",
      "Density is zero"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The region around a magnet where force is felt is",
    options: [
      "Electric field",
      "Magnetic field",
      "Gravitational field",
      "Force field"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A current-carrying conductor produces",
    options: [
      "Electric field only",
      "Magnetic field only",
      "Both electric and magnetic fields",
      "No field"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The unit of electric potential difference is",
    options: ["Ampere", "Volt", "Coulomb", "Ohm"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The efficiency of a machine can never exceed 100% because",
    options: [
      "Energy is destroyed",
      "Energy is created",
      "Some energy is lost as heat",
      "Work is zero"
    ],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = Some energy is lost as heat  ✓ (Option C)''',
  ),
  Question(
    questionText: "Which of the following particles has no charge?",
    options: ["Proton", "Electron", "Neutron", "Positron"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A body starts from rest and moves with constant acceleration. If it covers 50 m in 5 s, its acceleration is",
    options: ["2 m/s²", "4 m/s²", "6 m/s²", "8 m/s²"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4 m/s²  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A projectile is launched at 45°. The horizontal and vertical components of velocity are equal because",
    options: [
      "g = 0",
      "Angle is 45°",
      "Motion is uniform",
      "Air resistance is zero"
    ],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = Angle is 45°  ✓ (Option B)''',
  ),
  Question(
    questionText: "The dimensional formula of work is",
    options: ["ML²T⁻²", "MLT⁻²", "ML⁻¹T⁻²", "ML²T⁻¹"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A force varies with displacement as F = 2x. The work done from x = 0 to x = 2 m is",
    options: ["2 J", "4 J", "6 J", "8 J"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4 J  ✓ (Option B)''',
  ),
  Question(
    questionText: "Escape velocity does NOT depend on",
    options: [
      "Mass of planet",
      "Radius of planet",
      "Mass of object",
      "Gravitational constant"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Two capacitors in series always have",
    options: [
      "Equal charge",
      "Equal voltage",
      "Equal capacitance",
      "Zero energy"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A wire has resistance R. If length doubles and area halves, new resistance is",
    options: ["2R", "4R", "R/2", "R"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4R  ✓ (Option B)''',
  ),
  Question(
    questionText: "The gradient of a displacement-time graph gives",
    options: ["Velocity", "Acceleration", "Force", "Momentum"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "In SHM, acceleration is proportional to",
    options: ["Displacement", "Velocity", "Time", "Frequency"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "The SI unit of angular velocity is",
    options: ["rad/s", "m/s", "rad", "Hz"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "A body of mass m moving with velocity v has momentum",
    options: ["mv²", "½mv²", "mv", "m/v"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "In a closed system, total momentum is conserved because",
    options: [
      "Forces are balanced",
      "Energy is destroyed",
      "No external force acts",
      "Mass changes"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "A satellite in orbit is continuously falling because",
    options: [
      "No gravity acts",
      "Gravity provides centripetal force",
      "Velocity is zero",
      "Orbit is straight"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Pressure in a gas is due to",
    options: [
      "Molecules at rest",
      "Collisions of molecules with walls",
      "Volume only",
      "Temperature only"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Which quantity is independent of temperature?",
    options: [
      "Resistance",
      "Density of solids",
      "Volume of gases",
      "Pressure of gases"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A transformer steps up voltage because",
    options: [
      "Secondary has fewer turns",
      "Secondary has more turns",
      "Primary has no current",
      "Frequency changes"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The efficiency of a heat engine depends on",
    options: [
      "Input temperature only",
      "Output temperature only",
      "Temperature difference",
      "Pressure difference"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "A ray passing through the optical center of a lens",
    options: ["Bends", "Reflects", "Passes undeviated", "Absorbs"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The focal length of a convex mirror is",
    options: ["Positive", "Negative", "Zero", "Infinite"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Electric field strength is defined as",
    options: [
      "Force per unit charge",
      "Charge per unit force",
      "Energy per charge",
      "Voltage per current"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A body experiences SHM with amplitude A. Its maximum velocity is",
    options: ["ωA", "A/ω", "ω²A", "A²ω"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "The time period of a pendulum depends on",
    options: ["Mass", "Length", "Amplitude", "Material"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A particle moves in a circle of radius r at constant speed v. Its centripetal acceleration is",
    options: ["v/r", "v²/r", "r/v²", "rv"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The unit of gravitational field strength is",
    options: ["N", "N/kg", "kg/N", "m/s"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Ohm’s law is valid only when",
    options: [
      "Temperature is constant",
      "Voltage is zero",
      "Current is zero",
      "Resistance varies"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "Work done in lifting a body depends on",
    options: ["Path taken", "Height only", "Speed", "Time"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The area under a force-displacement graph represents",
    options: ["Power", "Work", "Energy loss", "Momentum"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A body floating in a fluid displaces fluid equal to",
    options: ["Its mass", "Its volume", "Its weight", "Its density"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The unit of frequency is equivalent to",
    options: ["s", "s⁻¹", "Hz²", "m/s"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "In a series circuit, current is",
    options: ["Divided", "Same everywhere", "Zero", "Infinite"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The internal resistance of a cell causes",
    options: [
      "Increase in voltage",
      "Loss of energy",
      "Increase in current",
      "No effect"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The magnetic field around a straight conductor is",
    options: ["Linear", "Circular", "Elliptical", "Random"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The direction of induced current is given by",
    options: [
      "Fleming’s left hand rule",
      "Fleming’s right hand rule",
      "Lenz’s law",
      "Ohm’s law"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "A radioactive decay follows",
    options: [
      "Linear law",
      "Exponential law",
      "Quadratic law",
      "Logarithmic law"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Half-life is the time taken for",
    options: [
      "All atoms to decay",
      "Half of atoms to decay",
      "Energy to double",
      "Mass to double"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Gamma rays are",
    options: [
      "Charged particles",
      "Neutral electromagnetic waves",
      "Protons",
      "Electrons"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The wavelength of a wave is the distance between",
    options: ["Crest and trough", "Two crests", "Two nodes", "Crest and node"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The Doppler effect describes change in",
    options: ["Speed", "Frequency", "Amplitude", "Energy"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A convex lens produces a real image when the object is",
    options: [
      "At focus",
      "Beyond focal length",
      "Inside focal length",
      "At infinity"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The refractive index is always",
    options: ["Less than 1", "Equal to 1", "Greater than 1", "Negative"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Impulse equals",
    options: [
      "Force × time",
      "Mass × velocity",
      "Force × distance",
      "Power × time"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "The efficiency of a machine is maximum when",
    options: [
      "Friction is high",
      "Energy loss is zero",
      "Load is zero",
      "Velocity ratio is zero"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "In thermal equilibrium, two bodies have equal",
    options: ["Mass", "Temperature", "Volume", "Energy"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Conduction is most effective in",
    options: ["Gases", "Liquids", "Solids", "Vacuum"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The unit of resistivity is",
    options: ["Ω", "Ωm", "Ω/m", "m/Ω"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Capacitance is defined as",
    options: ["Q/V", "V/Q", "QV", "Q²/V"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "The energy stored in an inductor is",
    options: ["LI", "½LI²", "LI²", "L/I"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A uniform rod has its centre of gravity at",
    options: ["End", "Middle", "One-third length", "One-quarter length"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The SI unit of momentum is",
    options: ["Ns", "kgm/s", "Both A and B", "Nm"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "A body in equilibrium has",
    options: [
      "Zero velocity",
      "Zero acceleration",
      "Zero force",
      "Maximum energy"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A body of mass 3 kg moving at 4 m/s collides and sticks to a stationary body of mass 1 kg. The final velocity is",
    options: ["2 m/s", "3 m/s", "4 m/s", "1 m/s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 3 m/s  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A force of 12 N acts on a body for 3 s. The impulse delivered is",
    options: ["4 Ns", "9 Ns", "36 Ns", "12 Ns"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 36 Ns  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A wire carries a current of 5 A for 2 minutes. The total charge passed is",
    options: ["300 C", "500 C", "600 C", "1000 C"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 600 C  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A 10 Ω resistor and a 20 Ω resistor are connected in series. The total resistance is",
    options: ["10 Ω", "20 Ω", "30 Ω", "40 Ω"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 30 Ω  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A body oscillates with frequency 2 Hz. The angular frequency is",
    options: ["2π rad/s", "4π rad/s", "π rad/s", "8π rad/s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4π rad/s  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A satellite orbits the Earth at constant speed. The force acting on it is",
    options: ["Tangential", "Zero", "Centripetal", "Frictional"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The work done in moving a charge across a potential difference is given by",
    options: ["Q/V", "V/Q", "QV", "Q²V"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A lens forms an image twice the size of the object. The magnification is",
    options: ["0.5", "1", "2", "4"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The efficiency of a system is 80%. If input energy is 500 J, useful output is",
    options: ["100 J", "200 J", "300 J", "400 J"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 400 J  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "A body moving in a straight line covers equal distances in equal intervals of time. Its motion is",
    options: [
      "Uniform acceleration",
      "Uniform velocity",
      "Random motion",
      "Circular motion"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The momentum of a 2 kg object moving at 6 m/s is",
    options: ["8 kgm/s", "10 kgm/s", "12 kgm/s", "14 kgm/s"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 12 kgm/s  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A transformer has efficiency of 90%. If output power is 900 W, input power is",
    options: ["800 W", "900 W", "1000 W", "1100 W"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1000 W  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A wave has wavelength 0.5 m and speed 100 m/s. Its frequency is",
    options: ["100 Hz", "200 Hz", "50 Hz", "25 Hz"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 200 Hz  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The focal length of a mirror is 15 cm. Its power (in diopters) is approximately",
    options: ["6.7 D", "0.067 D", "67 D", "1.5 D"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 6.7 D  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "A body has weight 50 N on Earth. On a planet where g is half that of Earth, its weight is",
    options: ["25 N", "50 N", "75 N", "100 N"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 25 N  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Two capacitors 2 µF and 3 µF are connected in parallel. The equivalent capacitance is",
    options: ["1.2 µF", "5 µF", "6 µF", "12 µF"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 5 µF  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A current of 4 A flows through a resistor of 3 Ω for 10 s. The heat generated is",
    options: ["120 J", "240 J", "480 J", "960 J"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Ohm's Law:
  V = IR

Given:
  Current (I) = 4.0 A
  Resistance (R) = 3.0 Ω

Solution:
  V = 4.0 × 3.0

∴ V = 12.0 V  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A body is projected upward with speed 40 m/s. Time to reach maximum height (g = 10 m/s²) is",
    options: ["2 s", "4 s", "6 s", "8 s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4 s  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The wavelength of a sound wave is 2 m and its frequency is 170 Hz. Its speed is",
    options: ["170 m/s", "340 m/s", "510 m/s", "680 m/s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 340 m/s  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A 5 kg object is lifted through 8 m. The work done (g = 10 m/s²) is",
    options: ["40 J", "80 J", "200 J", "400 J"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 400 J  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "A resistor of 10 Ω carries a current of 2 A. The voltage across it is",
    options: ["5 V", "10 V", "20 V", "40 V"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 20 V  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A body falls freely for 3 s. The distance covered (g = 10 m/s²) is",
    options: ["15 m", "30 m", "45 m", "90 m"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 45 m  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "The refractive index of a medium is 2. The speed of light in the medium is",
    options: ["1.5×10⁸ m/s", "2×10⁸ m/s", "3×10⁸ m/s", "1.5×10⁶ m/s"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1.5×10⁸ m/s  ✓ (Option A)''',
  ),
  Question(
    questionText: "A 12 V battery delivers 24 W of power. The current drawn is",
    options: ["1 A", "2 A", "3 A", "4 A"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 A  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A machine has velocity ratio 5 and efficiency 80%. The mechanical advantage is",
    options: ["2", "3", "4", "5"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4  ✓ (Option C)''',
  ),
  Question(
    questionText: "A body executing SHM has maximum velocity at",
    options: [
      "Extreme positions",
      "Mean position",
      "Anywhere",
      "Zero displacement"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A force of 100 N acts on a surface of area 0.25 m². The pressure is",
    options: ["250 Pa", "400 Pa", "500 Pa", "1000 Pa"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 400 Pa  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A radioactive sample reduces to one-eighth in 24 days. The half-life is",
    options: ["4 days", "6 days", "8 days", "12 days"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 8 days  ✓ (Option C)''',
  ),
  Question(
    questionText: "The unit of electric field intensity is",
    options: ["N/C", "C/N", "V/A", "J/C"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "A body moving with constant velocity has",
    options: [
      "Zero acceleration",
      "Increasing acceleration",
      "Constant acceleration",
      "Negative acceleration"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "A convex lens forms a real image when the object is placed",
    options: [
      "At focus",
      "Between focus and lens",
      "Beyond focus",
      "At the lens"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The pressure at the bottom of a liquid depends on",
    options: [
      "Surface area",
      "Shape of container",
      "Depth of liquid",
      "Volume of container"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A current of 3 A flows through a wire of resistance 4 Ω for 5 s. The energy dissipated is",
    options: ["60 J", "120 J", "180 J", "240 J"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 180 J  ✓ (Option C)''',
  ),
  Question(
    questionText: "The unit of magnetic field strength is",
    options: ["Tesla", "Weber", "Henry", "Ampere"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A wave undergoes reflection. The angle of incidence is always",
    options: [
      "Greater than angle of reflection",
      "Equal to angle of reflection",
      "Less than angle of reflection",
      "Unrelated"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A body experiences no net force. Its acceleration is",
    options: ["Maximum", "Zero", "Constant", "Increasing"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A 2 µF capacitor stores 0.02 C. The potential difference is",
    options: ["5 V", "10 V", "20 V", "100 V"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 100 V  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "A body has kinetic energy of 200 J and mass 4 kg. Its velocity is",
    options: ["5 m/s", "10 m/s", "15 m/s", "20 m/s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 10 m/s  ✓ (Option B)''',
  ),
  Question(
    questionText: "The efficiency of a pulley system is reduced mainly due to",
    options: ["Mass", "Friction", "Gravity", "Length"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The total mechanical energy of a freely falling body (ignoring air resistance)",
    options: ["Increases", "Decreases", "Remains constant", "Becomes zero"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Two cars moving in the same direction have speeds of 100 km/h and 130 km/h. What is the velocity of the faster car as measured by an observer in the slower car?",
    options: ["130 km/h", "230 km/h", "200 km/h", "30 km/h"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 30 km/h  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "A stone and a feather are dropped from the same height above the earth's surface. Ignoring air resistance, which of the following is correct?",
    options: [
      "The stone and feather will both reach the ground at the same time",
      "The stone will reach the ground first",
      "The feather will reach the ground first",
      "The feather will be blown away by the wind"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A car moves with an initial velocity of 25 m/s and reaches a velocity of 45 m/s in 10s. What is the acceleration of the car?",
    options: ["5 m/s²", "25 m/s²", "20 m/s²", "2 m/s²"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 m/s²  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "An object is weighed at different locations on the earth. What will be the right observation?",
    options: [
      "Both the mass and weight vary",
      "The weight is constant while the mass varies",
      "The mass is constant while the weight varies",
      "Both the mass and weight are constant"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A bob of weight 0.1N hangs from a string of length 50cm. A horizontal force pulls the bob until the string makes an angle of 60° with the vertical. The work done is:",
    options: ["0.250 J", "0.025 J", "0.050 J", "0.500 J"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.025 J  ✓ (Option B)''',
  ),
  Question(
    questionText: "The surfaces of conveyor belts are made rough so as to:",
    options: [
      "prevent the load from slipping",
      "make them stronger",
      "enable them to carry more load",
      "protect them while carrying load"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A machine of velocity ratio 6 requires an effort of 400N to raise a load of 800N through 1m. Find the efficiency of the machine.",
    options: ["50%", "22.2%", "33.3%", "55.6%"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 33.3%  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "If a wire 30cm long is extended to 30.5cm by a force of 300N, find the strain energy of the wire.",
    options: ["7.50 J", "750.00 J", "75.00 J", "0.75 J"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.75 J  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "In a hydraulic press, the pump piston exerts a pressure of 100 Pa on the liquid. What force is exerted in the second piston of cross-sectional area 3 m²?",
    options: ["200 N", "100 N", "150 N", "300 N"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 300 N  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "The accurate measurement of the relative density of a substance in its powdered form is done with a beam balance and:",
    options: ["an eureka can", "a burette", "a pipette", "a density bottle"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "A hydrometer is an instrument used in measuring:",
    options: [
      "density of liquid",
      "relative density of a liquid",
      "relative humidity of a liquid",
      "vapour pressure of a fluid"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "One special advantage of alcohol over mercury as a thermometric liquid is its:",
    options: [
      "low freezing point",
      "low boiling point",
      "high specific heat capacity",
      "low density"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "Two metals P and Q have a linear expansivity ratio of 2:3 and length ratio of 3:4. If heated through the same temperature, what is the ratio of their increase in lengths?",
    options: ["5:7", "2:1", "1:2", "7:5"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1:2  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Oil density becomes 0.4 kg/m³ with a volume of 20 m³. What was its initial volume when its initial density was 0.8 kg/m³?",
    options: ["10 m³", "5 m³", "8 m³", "12 m³"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 10 m³  ✓ (Option A)''',
  ),
  Question(
    questionText: "Heat is radiated by all hot objects in the form of:",
    options: ["light energy", "solar energy", "infrared ray", "x-rays"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "If a container is filled with ice to the brim, what happens to the level of water when the ice completely melts?",
    options: [
      "The water in the glass overflows",
      "The level of water drops",
      "The level of water remains unchanged",
      "The level of water goes up"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The small droplet of water that forms on the grass in the early hours of the morning is:",
    options: ["dew", "mist", "fog", "hail"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "A vapour is said to be saturated when:",
    options: [
      "more molecules return to the liquid than leave it",
      "the vapour pressure is atmospheric",
      "the temperature of the vapour varies",
      "a dynamic equilibrium exists between liquid and vapour molecules"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "The pressure of one mole of an ideal gas of volume 0.01 m³ at a temperature of 27°C is (R = 8.3 J/mol·K):",
    options: [
      "2.24 x 10^4 N/m²",
      "2.24 x 10^5 N/m²",
      "2.49 x 10^5 N/m²",
      "2.49 x 10^4 N/m²"
    ],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.49 x 10^5 N/m²  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "The wavelength of a wave travelling with a velocity of 420 m/s is 42m. What is its period?",
    options: ["1.0s", "0.1s", "0.5s", "1.2s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.1s  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The sound of an electric bell dies down slowly when air is pumped out from a bottle because:",
    options: [
      "sound cannot pass through the bottle",
      "sound can pass through a vacuum",
      "sound needs a material medium",
      "the wavelength of sound becomes greater"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "During a thunderstorm, the sound is heard over a long time. This phenomenon is referred to as:",
    options: [
      "refraction of sound",
      "reverberation",
      "superposition",
      "diffraction of sound"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The velocity of sound in air at 16°C is 340 m/s. What will it be when the temperature is raised to 127°C (ignoring pressure effects)?",
    options: ["4,000 m/s", "160,000 m/s", "8,000 m/s", "400 m/s"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 400 m/s  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "In comparing the camera and the human eye, the film of the camera functions as the:",
    options: ["iris", "pupil", "cornea", "retina"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "An object 4 cm high is placed 15 cm from a concave mirror of focal length 5 cm. The size of the image is:",
    options: ["3 cm", "5 cm", "4 cm", "2 cm"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 cm  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "An object is embedded in ice, 10cm below the surface. If the refractive index of ice is 1.50, the apparent depth is:",
    options: ["6.67 cm", "7.63 cm", "7.50 cm", "2.50 cm"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 6.67 cm  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Which of the following is used for the correction of short-sightedness?",
    options: ["Concave lens", "Concave mirror", "Convex mirror", "Convex lens"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "Dispersion occurs when white light passes through a glass prism because of the:",
    options: [
      "different speeds of the colours in the glass",
      "high density of the glass",
      "defects in the glass",
      "different hidden colours in the glass"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "When a positively charged rod is brought nearer the cap of a positively charged electroscope, the leaves divergence will:",
    options: ["converge", "remain constant", "diverge", "be induced"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Three capacitors of 2µF, 4µF and 8µF are in parallel across 6V. The total energy stored is:",
    options: [
      "6.90 x 10^-6 J",
      "6.90 x 10^-4 J",
      "2.52 x 10^-4 J",
      "2.52 x 10^-6 J"
    ],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.52 x 10^-4 J  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A cell of emf 12V and internal resistance 4Ω is connected to an external resistor of 2Ω. Find the current flow.",
    options: ["4 A", "2 A", "3 A", "5 A"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 A  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "Three 4Ω resistors connected in parallel have a p.d. of 16V applied across them. What is the total current?",
    options: ["12 A", "8 A", "10 A", "14 A"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 12 A  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Power supply is transmitted at high voltage and low current in order to:",
    options: [
      "increase the power supply",
      "prevent overheating of the coil",
      "make it travel fast",
      "reduce energy loss in cables"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "A 10mA galvanometer is converted to a 5V voltmeter using a 498Ω series resistor. The galvanometer resistance is:",
    options: ["2 Ω", "10 Ω", "5 Ω", "1 Ω"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 Ω  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Two inductors of 5 mH and 15 mH are in series with a 5A current. The total energy stored is:",
    options: ["250.0 J", "50.0 J", "62.5 J", "0.25 J"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.25 J  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "In an alternating current circuit at resonance, the phase angle (lead or lag) is:",
    options: ["π/2", "0°", "π/3", "π"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0°  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "In Faraday's law of electrolysis, the slope of a mass vs quantity of electricity graph gives:",
    options: [
      "the electrochemical equivalent",
      "the charge released",
      "the current flowing",
      "the energy released"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "In a discharge tube, most of the gas is pumped out so that electricity is conducted at:",
    options: ["steady voltage", "high pressure", "low pressure", "low voltage"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The radioisotope U-235 decays by emitting two alpha particles and three beta particles. What is the resulting (Mass, Atomic) number?",
    options: ["(227, 91)", "(231, 91)", "(227, 89)", "(231, 89)"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = (231, 91)  ✓ (Option B)''',
  ),
  Question(
    questionText: "Transistors are primarily used for the:",
    options: [
      "conversion of a.c. to d.c.",
      "conversion of d.c. to a.c.",
      "amplification of signals",
      "rectification of signals"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Which of the following is a pure semiconductor?",
    options: ["Silicon", "Phosphorus", "Transistor", "Carbon"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A carpenter on top of a roof 20m high dropped a hammer of mass 1.5kg and it fell freely to the ground. The kinetic energy of the hammer just before hitting the ground is (g = 10 m/s²):",
    options: ["450 J", "600 J", "150 J", "300 J"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 300 J  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "Two balls X and Y weighing 5g and 50kg respectively were thrown up vertically at the same time with a velocity of 100 m/s. How will their positions be one second later?",
    options: [
      "X and Y will both be at the same height from the point of throw",
      "X and Y will be 500m from each other",
      "Y will be 500m ahead of X",
      "X will be 500m ahead of Y"
    ],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = X and Y will both be at the same height from the point of throw  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "A man standing on a lift that is descending at an acceleration equal to 'g' does not feel any weight because:",
    options: [
      "there is no gravitational pull on the man",
      "the inside of the lift is air tight",
      "the lift is in vacuum",
      "there is no reaction from the floor of the lift"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "An object of mass 2kg moves with a velocity of 10 m/s round a circle of radius 4m. Calculate the centripetal force on the object.",
    options: ["40 N", "25 N", "100 N", "50 N"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 50 N  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "If it takes an object 3s to fall freely to the ground from a certain height, what is the distance covered by the object? (g = 10 m/s²)",
    options: ["60 m", "90 m", "30 m", "45 m"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 45 m  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "If a tube of small radius opened at both ends is placed in a liquid, the liquid will:",
    options: [
      "rise above the liquid level if the liquid does not wet the glass",
      "remain at the same level always",
      "fall below the liquid level if the liquid wets the glass",
      "fall below the liquid level if the liquid does not wet the glass"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "Pressure in a liquid is dependent on which of the following? I. Density of the liquid; II. Depth below the surface; III. Surface area of the liquid.",
    options: [
      "I and III only",
      "I and II only",
      "II and III only",
      "I, II and III"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "Which of the following are qualities of a good thermometer? I. High thermal capacity; II. High sensitivity; III. Easy readability; IV. Accuracy over a wide range.",
    options: [
      "II, III and IV",
      "I and II",
      "I, II, III and IV",
      "I, III and IV"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A machine is used to lift a load of 20 N through a height of 10m. If the efficiency of the machine is 40%, how much work is done by the effort?",
    options: ["120 J", "80 J", "500 J", "300 J"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 500 J  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Which of the following could be effectively used to reduce friction?",
    options: ["Petrol", "Kerosene", "Grease", "Water"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A copper wire was subjected to a tensile stress of 7.7 x 10^7 N/m². Calculate the tensile strain. (Young modulus = 1.1 x 10^11 N/m²)",
    options: ["2.2 x 10^-4", "2.0 x 10^-5", "7.0 x 10^-3", "7.0 x 10^-4"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 7.0 x 10^-4  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "An object weighs 300N in air and 220N in water. What is the upthrust exerted by the liquid?",
    options: ["80 N", "50 N", "520 N", "220 N"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 80 N  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "A block of aluminium is heated electrically by a 30 W heater. If the temperature rises by 100°C in 5 minutes, the heat capacity of the aluminium is:",
    options: ["200 J/K", "900 J/K", "90 J/K", "100 J/K"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 90 J/K  ✓ (Option C)''',
  ),
  Question(
    questionText: "A perfect emitter or absorber of radiant energy is a:",
    options: ["red body", "conductor", "black body", "white body"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The phenomenon that shows that increase in pressure lowers the melting point of ice can be observed in:",
    options: ["regelation", "sublimation", "condensation", "coagulation"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "If the volume of a gas increases steadily as the temperature increases at constant pressure, the gas obeys:",
    options: ["Charles' law", "Graham's law", "Boyle's law", "pressure law"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "Steam burn is more severe than that of boiling water because:",
    options: [
      "steam burn is dependent on relative humidity",
      "steam burn is independent of relative humidity",
      "steam possesses greater heat energy per unit mass",
      "water boils at a higher temperature"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Which of the following types of waves needs a material medium for propagation?",
    options: ["X-rays", "Sound waves", "Light waves", "Radio waves"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The ground is often cold at night because the:",
    options: [
      "atmosphere reflects the sun's energy at night",
      "atmosphere absorbs the sun's energy at night",
      "earth radiates heat to the atmosphere at night",
      "sun no longer shines at night"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Which of the following processes can be explained using the kinetic theory? I. Change of state; II. Diffusion; III. Radiation; IV. Osmosis.",
    options: [
      "I, II and IV",
      "I, II, III and IV",
      "I, II and III",
      "I, III and IV"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "When the human eye loses its power of accommodation due to aging, the defect is:",
    options: [
      "long-sightedness",
      "short-sightedness",
      "presbyopia",
      "astigmatism"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A wire has a frequency of 255Hz when stretched by 225 N. If the force increases to 324 N, what is the new frequency?",
    options: ["356 Hz", "306 Hz", "512 Hz", "488 Hz"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 306 Hz  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A far-sighted person cannot see objects closer than 50cm. Determine the power of the lens to see at 25cm.",
    options: ["+4.0 D", "+2.0 D", "+1.0 D", "+3.0 D"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = +2.0 D  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "Which of the following electromagnetic waves has the highest frequency?",
    options: ["X-rays", "Ultra-violet rays", "Radio waves", "Infrared-rays"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "When a red rose flower is observed in blue light, what colour does it appear?",
    options: ["Yellow", "Red", "Blue", "Black"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "The eclipse of the sun occurs when the:",
    options: [
      "moon's umbra falls on some part of the earth",
      "moon is between the sun and the earth",
      "earth is between the sun and the moon",
      "moon is not completely hidden"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A cannon is fired from town X. After how long is the sound heard at town Y 4.95 km away? (v = 330 m/s)",
    options: ["15 s", "0 s", "10 s", "12 s"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 15 s  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "An image in a convex lens is upright magnified 3 times. If the focal length is 15cm, what is the object distance?",
    options: ["14 cm", "10 cm", "25 cm", "26 cm"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 10 cm  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The capacitance of a capacitor is 20 µF in air and 60 µF with a dielectric. What is the dielectric constant?",
    options: ["2.0", "0.3", "6.0", "3.0"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 3.0  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "If the cost is N4 per kWh, what is the cost of operating an appliance (250 V, 2 A) for 6 hours?",
    options: ["N24", "N0.12", "N12", "N16"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = N12  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "The correct expression for the potential at a point, distance r from a charge q, is:",
    options: ["q / (4πε₀r²)", "q / (4πε₀r)", "q² / (4πε₀r²)", "q² / (4πε₀r)"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = q / (4πε₀r)  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "Three cells each of e.m.f 2V and internal resistance 2Ω are in parallel. The total e.m.f and internal resistance are:",
    options: ["6 V, 0.7 Ω", "6 V, 6.0 Ω", "2 V, 0.67 Ω", "2 V, 6.0 Ω"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 V, 0.67 Ω  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "In homes, electrical appliances and lamps are connected in parallel because:",
    options: [
      "less voltage will be used",
      "it allows independent control and uniform voltage",
      "series connection uses high voltage",
      "less current will be used"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A radioactive isotope has a decay constant of 10^-5 s^-1. Calculate its half-life.",
    options: [
      "6.93 x 10^4 s",
      "6.93 x 10^-6 s",
      "6.93 x 10^-5 s",
      "6.93 x 10^5 s"
    ],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 6.93 x 10^4 s  ✓ (Option A)''',
  ),
  Question(
    questionText: "Which of the following is a property of steel?",
    options: [
      "It can easily be magnetized and demagnetized",
      "It cannot retain its magnetism",
      "It is used for temporary magnets",
      "It is used for making permanent magnets"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "If the threshold frequency for tungsten is 1.3 x 10^15 Hz, what is its work function? (h = 6.6 x 10^-34 Js)",
    options: [
      "8.85 x 10^-18 J",
      "8.58 x 10^-19 J",
      "8.58 x 10^-15 J",
      "8.58 x 10^-17 J"
    ],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 8.58 x 10^-19 J  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "In an a.c. circuit, the ratio of r.m.s value to peak value of current is:",
    options: ["1 / √2", "√2", "2", "1/2"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1 / √2  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Two inductors of 4H and 8H are in series with a 10A current. What is the energy stored in them?",
    options: ["250 J", "500 J", "50 J", "600 J"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 600 J  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "In measuring high frequency a.c., the instrument used is the:",
    options: [
      "hot wire ammeter",
      "d.c. ammeter",
      "moving coil ammeter",
      "moving iron ammeter"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "The bond between silicon and germanium is:",
    options: ["electrovalent", "covalent", "ionic", "dative"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "Which of the following materials has an increase in resistance with temperature?",
    options: ["Electrolyte", "Water", "Metals", "Wood"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The electrical properties of germanium can be altered drastically by the addition of impurities. The process is referred to as:",
    options: ["doping", "saturation", "bonding", "amplification"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "In order to remove the error of parallax when taking measurements with a metre rule, the eye should be focused:",
    options: [
      "slantingly towards the left",
      "slantingly towards the right",
      "vertically downwards on the markings",
      "vertically upwards on the markings"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Calculate the total distance covered by a train before coming to rest if its initial speed is 30 m/s with a constant retardation of 0.1 m/s²:",
    options: ["5500m", "4500m", "4200m", "3000m"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4500m  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A car starts from rest and moves with a uniform acceleration of 30 m/s² for 20s. Calculate the distance covered at the end of the motion:",
    options: ["6km", "12km", "18km", "24km"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 6km  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "A rocket is fired from the earth's surface to a distant planet. By Newton's law of universal gravitation, the force F will:",
    options: [
      "increase as r reduces",
      "increase as G varies",
      "remains constant",
      "increases as r increases"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "If a freely suspended object is pulled to one side and released, it oscillates because the:",
    options: [
      "acceleration is directly proportional to the displacement",
      "motion is directed away from equilibrium",
      "acceleration is proportional to square of displacement",
      "velocity is minimum at equilibrium"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "An object moves in a circular path of radius 0.5m with a speed of 1 m/s. What is its angular velocity?",
    options: ["8 rad/s", "4 rad/s", "2 rad/s", "1 rad/s"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 rad/s  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "An object of mass 20kg slides down an inclined plane at an angle of 30° at a constant speed. The coefficient of friction is:",
    options: ["0.28", "0.58", "0.50", "0.87"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.58  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A block and tackle raises a load of 25N through 30m. If the work done against friction is 1500 J, what is the efficiency?",
    options: ["62.5%", "73.3%", "33.3%", "94.3%"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 33.3%  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "If a load of 1kg stretches a cord by 1.2cm, what is the force constant of the cord? (g = 10 m/s²)",
    options: ["866 N/m", "833 N/m", "769 N/m", "667 N/m"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 833 N/m  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "An object of volume 1 m³ and mass 2kg is totally immersed in a liquid of density 1 kg/m³. Calculate its apparent weight (g = 10 m/s²):",
    options: ["20 N", "10 N", "2 N", "1 N"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 10 N  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The pressure at any point in a liquid at rest depends only on the:",
    options: [
      "depth and the density",
      "mass and the volume",
      "quantity and surface area",
      "surface area and viscosity"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A balloon of volume 300 m³ is filled with hydrogen. If the density of air is 1.3 kg/m³, find the upthrust (g = 10 m/s²):",
    options: ["3000N", "3800N", "3900N", "4200N"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 3900N  ✓ (Option C)''',
  ),
  Question(
    questionText: "Clinical examples of thermometers are usually:",
    options: [
      "pressure gas thermometer",
      "resistance thermometer",
      "alcohol thermometer",
      "mercury-in-glass thermometer"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "Linear expansivity ratio P:Q is 2:3 and length ratio 3:4. Ratio of increase in lengths for same temp change is:",
    options: ["1:2", "2:1", "8:9", "9:8"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1:2  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "2000 cm³ of gas is at 27°C and 700mmHg. What is the volume at STP?",
    options: ["1896.5 cm³", "1767.3 cm³", "1676.3 cm³", "1456.5 cm³"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1676.3 cm³  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Calculate the temperature change when 500 J is supplied to 100g of water (c = 4200 J/kg·K):",
    options: ["12.1°C", "2.1°C", "1.2°C", "0.1°C"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.1°C  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "Which of the following is NOT a factor that increases the rate of evaporation?",
    options: [
      "Increase in atmospheric pressure",
      "Rise in temperature",
      "Increase in average molecular speed",
      "Increase in kinetic energy of molecules"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "Heat required to melt 1kg of ice at -30°C (Lf = 3.5e5, c_ice = 2100 J/kg·K):",
    options: [
      "4.13 x 10^5 J",
      "4.13 x 10^4 J",
      "3.56 x 10^4 J",
      "3.56 x 10^5 J"
    ],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4.13 x 10^5 J  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Which is correct about Brownian motion? I. Rapid/irregular; II. Evidence of molecules; III. Only in gases; IV. Evidence of random motion.",
    options: [
      "I, II and III",
      "II, III and IV",
      "I, III and IV",
      "I, II and IV"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "The equation of a wave is y = 15 sin 2/5(60t - x). What is its wavelength?",
    options: ["60π m", "15π m", "5π m", "10π m"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 10π m  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "Which of the following factors will affect the velocity of sound?",
    options: [
      "Increase in pitch",
      "Increase in loudness",
      "Wind direction",
      "Pressure change at constant temp"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The characteristic of a vibration that determines its intensity is the:",
    options: ["Frequency", "Overtone", "Wavelength", "Amplitude"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "Where should a man place his face to get an enlarged image with a concave mirror?",
    options: ["between C and F", "at F", "between F and the pole", "at C"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Building is 300m away, screen is 5cm from pinhole. If image is 2.5cm high, building height is:",
    options: ["150m", "50m", "100m", "150m"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 150m  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "The magnification of an object 2cm tall placed 10cm in front of a plane mirror is:",
    options: ["6.0", "1.0", "0.7", "0.6"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1.0  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "After reflection from a concave mirror, rays of light from the sun converge:",
    options: ["At C", "At the focus", "Beyond C", "Between F and C"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A glass block (n=1.5) of thickness 10cm is on an object. The vertical displacement is:",
    options: ["3.33cm", "5.00cm", "6.67cm", "8.50cm"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 3.33cm  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Conditions for total internal reflection: I. Less dense to denser; II. i > Critical angle; III. Denser to less dense.",
    options: ["I & II", "I & III", "II & III", "II only"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The use of lenses is NOT applicable in the:",
    options: ["projector", "human eye", "periscope", "telescope"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Dispersion of white light is the ability of white light to:",
    options: [
      "Penetrate air/water",
      "Move in straight line",
      "Move around corners",
      "Separate into component colours"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "An accumulator can start a car but 12V dry cells cannot because the accumulator:",
    options: [
      "current capacity is high",
      "current capacity is low",
      "cannot be recharged",
      "cannot be connected"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "The fuse in an electric device is always connected to the:",
    options: ["Neutral side", "Earth side", "Live side", "Terminal side"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Charge 1e-8 C, speed 300 m/s, Force 1.8e-8 N. What is the magnetic field magnitude?",
    options: ["6.0 T", "6.0 x 10^-2 T", "6.0 x 10^-3 T", "6.0 x 10^-4 T"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 6.0 x 10^-3 T  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "The current is I = 10 sin wt. The d.c. equivalent (r.m.s) current is:",
    options: ["5.0A", "7.1A", "10.0A", "14.1A"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 7.1A  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "Length 1m, v=50m/s, angle 30°, B=1.5T. What is the induced e.m.f?",
    options: ["37.5V", "50.5V", "75.0V", "80.5V"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 37.5V  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Which of the following particles CANNOT be deflected by electric/magnetic fields?",
    options: [
      "Gamma rays",
      "Alpha particles",
      "Wave particles",
      "Beta particles"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A material has 1000 atoms. Half-life is 20s. Time taken for 125 atoms to remain is:",
    options: ["20 seconds", "40 seconds", "60 seconds", "80 seconds"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 60 seconds  ✓ (Option C)''',
  ),
  Question(
    questionText: "The p-n junction diodes can act as rectifiers because they:",
    options: [
      "Conduct current when forward biased",
      "Conduct current when reverse-biased",
      "Block current when forward biased",
      "Conduct current in both directions"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "If a reverse-biased voltage is applied across a p-n junction, the depletion layer width is:",
    options: ["Increased", "Decreased", "Constant", "Halved"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "When a brick is taken from the earth's surface to the moon, its mass:",
    options: ["remains constant", "reduces", "increases", "becomes zero"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "The pair of physical quantities that are scalar only are:",
    options: [
      "volume and area",
      "moment and momentum",
      "length and displacement",
      "impulse and time"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A simple pendulum of length 0.4m has a period of 2s. What is the period of a similar pendulum of length 0.8m at the same place?",
    options: ["8s", "4s", "2.83s", "1.41s"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.83s  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A train with an initial velocity of 20 m/s is subjected to a uniform deceleration of 2 m/s². The time required to bring the train to a complete halt is:",
    options: ["5s", "10s", "20s", "40s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 10s  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "Calculate the apparent weight loss of a man weighing 70kg in an elevator moving downwards with an acceleration of 1.5 m/s² (g = 10 m/s²):",
    options: ["686N", "105N", "581N", "1105N"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 105N  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A piece of cork floats in a liquid. What fraction of its volume will be immersed? (Density of cork = 250 kg/m³; density of liquid = 1250 kg/m³):",
    options: ["0.8", "0.5", "0.2", "0.1"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.2  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "An object is moving with a velocity of 5 m/s. At what height must a similar body be situated to have potential energy equal to the kinetic energy of the moving body? (g = 10 m/s²)",
    options: ["25.0m", "20.0m", "1.25m", "1.0m"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1.25m  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "If a pump is capable of lifting 5000kg of water through a vertical height of 60m in 15 min, the power of the pump is:",
    options: ["2.5 x 10^5 W", "2.5 x 10^4 W", "3.3 x 10^3 W", "3.3 x 10^2 W"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 3.3 x 10^2 W  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "The coefficient of friction between two perfectly smooth surfaces is:",
    options: ["infinity", "one", "half", "zero"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "What effort will a machine of efficiency 90% apply to lift a load of 180N if its effort arm is twice as long as its load arm?",
    options: ["80N", "90N", "100N", "120N"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 100N  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Calculate the work done when a force of 20N stretches a spring by 50mm:",
    options: ["0.5J", "1.5J", "2.0J", "2.5J"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.5J  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "At what depth below sea-level would one experience a change of pressure equal to one atmosphere? (Density = 1000 kg/m³; 1 atm = 10^5 N/m²; g = 10 m/s²):",
    options: ["0.1 m", "1.0m", "10.0m", "100.0m"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 10.0m  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "What volume of alcohol (density 800 kg/m³) will have the same mass as 4.2 m³ of petrol (density 700 kg/m³)?",
    options: ["0.8 m³", "1.4 m³", "3.675 m³", "4.9 m³"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 3.675 m³  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Calculate the length which corresponds to a temperature of 20°C if the ice and steam points of a thermometer are 400 mm apart:",
    options: ["20mm", "30mm", "60mm", "80mm"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 80mm  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "A wire of 100.0m at 30°C has linear expansivity of 2 x 10^-5 /K. Calculate the length of the wire at 10°C:",
    options: ["100.08m", "100.04m", "99.96m", "99.92m"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 99.96m  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A gas at a pressure of 10^5 N/m² expands from 0.6 m³ to 1.2 m³ at constant temperature, the work done is:",
    options: ["7.0 x 10^6 J", "6.0 x 10^6 J", "6.0 x 10^5 J", "6.0 x 10^4 J"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 6.0 x 10^4 J  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "Two liquids X and Y have same mass and heat quantity. If temperature rise in X is twice that of Y, the ratio of specific heat capacity X:Y is:",
    options: ["2:1", "1:2", "4:1", "1:4"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "Foods cook quicker in salt water than in pure water because of the effect of:",
    options: [
      "dissolved substances on the boiling point",
      "atmospheric pressure on the boiling point",
      "food nutrients on the thermal energy",
      "salts on the thermal conductivity of water"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "Steam from boiling water causes more damage on the skin than boiling water because:",
    options: [
      "water has a high specific heat",
      "steam possesses latent heat of vaporization",
      "the steam is at higher temperature than the water",
      "steam brings heat more easily by convection"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "What happens to the boiling point of pure water when it is heated 30m below sea level?",
    options: [
      "It will be more than 100°C",
      "It will be less than 100°C",
      "It will still be at 100°C",
      "It will be fluctuating"
    ],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = It will be more than 100°C  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "The rise or fall of liquid in a narrow tube is because of the:",
    options: ["viscosity", "surface tension", "friction", "osmotic pressure"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The mechanism of heat transfer through the vibration of molecules of the medium is:",
    options: ["convection", "conduction", "radiation", "diffusion"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A wave that travels through stretched strings is known as a:",
    options: [
      "electromagnetic wave",
      "micro wave",
      "mechanical wave",
      "seismic wave"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Transverse and longitudinal waves differ essentially in their:",
    options: [
      "frequency",
      "amplitude",
      "direction of vibration of the particles",
      "period of vibration"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "What is the velocity of sound at 100°C if the velocity at 0°C is 340 m/s?",
    options: ["497 m/s", "440 m/s", "397 m/s", "240 m/s"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 397 m/s  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "If a sonometer has a fundamental frequency of 450Hz, what is the frequency of the fifth overtone?",
    options: ["2700Hz", "456Hz", "2250Hz", "75Hz"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2700Hz  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "A man 1.5m tall is 3m from a pinhole camera with 0.1m screen distance. What is the image height?",
    options: ["0.05m", "0.15m", "0.30m", "1.00m"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.05m  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "A ray passing through the centre of curvature of a concave mirror is reflected at an angle of incidence of:",
    options: ["0°", "45°", "90°", "180°"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "Total internal reflection will not occur when light travels from:",
    options: [
      "water to air",
      "water into glass",
      "glass to air",
      "glass into water"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "If the magnification of objective and eyepiece lenses are 4 and 7, the total magnification is:",
    options: ["2", "3", "11", "28"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 28  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "The angle of deviation of various colours in a prism increases in the order:",
    options: [
      "red -> green -> blue",
      "green -> violet -> blue",
      "blue -> red -> green",
      "blue -> green -> red"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "Calculate the force on an electron (1.6 x 10^-19 C) in a field of intensity 10^5 V/m:",
    options: [
      "1.6 x 10^-11 N",
      "1.6 x 10^-12 N",
      "1.6 x 10^-13 N",
      "1.6 x 10^-14 N"
    ],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1.6 x 10^-14 N  ✓ (Option D)''',
  ),
  Question(
    questionText: "Capacitors are used in induction coils to:",
    options: [
      "control circuits",
      "dissipate energy",
      "prevent electric sparks",
      "prevent distortion"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A cell of 1.5V emf is in series with a 4Ω internal resistance and 1Ω external resistor. Find the current:",
    options: ["0.3A", "3.0A", "1.5A", "1.00A"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.3A  ✓ (Option A)''',
  ),
  Question(
    questionText: "Which of the following obeys Ohm's law?",
    options: ["electrolytes", "metals", "diode", "glass"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "Ten 40W and five 100W bulbs are lit for 10 hours. If 1 unit = #5, the total cost is:",
    options: ["#90", "#50", "#45", "#40"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = #45  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "An electric device is rated 2000W, 250V. Calculate the maximum current it can take:",
    options: ["9A", "8A", "7A", "6A"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 8A  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "When a charge moves through a circuit in the direction of an electric force, it:",
    options: [
      "gains both potential and kinetic energy",
      "gains potential and loses kinetic",
      "loses potential and gains kinetic energy",
      "loses both potential and kinetic energy"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "To convert a galvanometer to a voltmeter, a:",
    options: [
      "high resistance is connected to it in series",
      "high resistance is connected to it in parallel",
      "low resistance is connected to it in series",
      "low resistance is connected to it in parallel"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "Induced emfs are best explained using:",
    options: ["Ohm's law", "Faraday's law", "Coulomb's law", "Lenz's law"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "If 2.5A flows for 3 hours and 1.8g is deposited, what mass is deposited if 4A flows for 4.8 hours?",
    options: ["2.4g", "3.2g", "4.6g", "4.8g"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 4.6g  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Calculate the energy of the third level (n=3) of an atom if the ground state energy is -24eV:",
    options: ["-9.20eV", "-8.20eV", "-2.67eV", "-1.75eV"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = -2.67eV  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "In photo-emission, the number of photoelectrons ejected per second depends on the:",
    options: [
      "frequency of the beam",
      "work function of the metal",
      "threshold frequency of the metal",
      "intensity of the beam"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "The particle nature of light is demonstrated by the:",
    options: [
      "photoelectric effect",
      "speed of light",
      "colours of light",
      "diffraction of light"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "The energy of a photon having a wavelength of 10^-10 m is (h=6.63e-34 Js, c=3e8 m/s):",
    options: [
      "2.0 x 10^-15 J",
      "1.7 x 10^-13 J",
      "2.0 x 10^-12 J",
      "2.0 x 10^-18 J"
    ],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.0 x 10^-15 J  ✓ (Option A)''',
  ),
  Question(
    questionText: "The bond between silicon and germanium is:",
    options: ["dative", "covalent", "trivalent", "ionic"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "What is the least possible error encountered when taking measurement with a meter rule?",
    options: ["0.1mm", "1.0mm", "0.5mm", "0.2mm"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.5mm  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "A quantity which requires magnitude and direction to be specified is:",
    options: ["Temperature", "Distance", "Displacement", "Mass"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Which of the quantities listed are vectors? I. Electrical potential; II. Torque; III. Kinetic Energy; IV. Momentum.",
    options: ["II and IV", "I and II", "I and III", "II and III"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "Which type of motion do the wheels of a moving car undergo?",
    options: [
      "Vibratory and translational",
      "Random and translational",
      "Rotational and oscillatory",
      "Translational and rotational"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "A car accelerates uniformly from rest at 3 m/s². Its velocity after traveling 24m is:",
    options: ["12 m/s", "144 m/s", "72 m/s", "36 m/s"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 12 m/s  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Calculate the escape velocity if the radius of the earth is 6.4 x 10^6 m (g = 10 m/s²):",
    options: ["25.3 km/s", "4.2 km/s", "4.0 km/s", "11.3 km/s"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 11.3 km/s  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "An object weighs 800N on earth. On a planet where g is 1/3 of earth's, its weight is:",
    options: ["480N", "120N", "266.7N", "360N"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 266.7N  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "For an object to be in equilibrium under parallel forces, the vector sum of the forces must be:",
    options: ["Average", "Zero", "Negative", "Positive"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "What happens when three coplanar non-parallel forces are in equilibrium?",
    options: [
      "Their lines of action are parallel",
      "They are represented in magnitude only",
      "They are represented in direction only",
      "Their lines of action meet at a point"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "A mass of 20kg is released from 10m. The kinetic energy just before hitting the ground is (g = 10 m/s²):",
    options: ["200J", "4000J", "2000J", "500J"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2000J  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "The energy in the nucleus of atoms produce heat which can be used to generate:",
    options: [
      "Kinetic energy",
      "Mechanical energy",
      "Electrical energy",
      "Potential energy"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Efficiency is 75%, Load is 1000N, Velocity Ratio is 4. Calculate the effort:",
    options: ["343.32N", "233.33N", "333.33N", "334.33N"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 333.33N  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Load 800N, Effort 250N, Wheel radius 800mm, Axle radius 200mm. Efficiency is:",
    options: ["90%", "80%", "85%", "87%"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 80%  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "A force of 500N is applied to a wire of area 0.2 m². The tensile stress is:",
    options: [
      "2.5 x 10^4 N/m²",
      "1.0 x 10^2 N/m²",
      "1.0 x 10^3 N/m²",
      "2.5 x 10^3 N/m²"
    ],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.5 x 10^3 N/m²  ✓ (Option D)''',
  ),
  Question(
    questionText: "What is the equivalent of 20K in the Celsius scale?",
    options: ["293°C", "68°C", "36°C", "-253°C"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = -253°C  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "Glass volume 2e4 cm³ is heated from 20°C to 50°C. If linear expansivity is 9e-6 /K, final volume is:",
    options: ["20,016.2 cm³", "20,005.4 cm³", "20,008.1 cm³", "20,013.5 cm³"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 20,016.2 cm³  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "The equation P^a V^b T^c = constant reduces to Charles' Law if:",
    options: [
      "a=1, b=1, c=0",
      "a=1, b=0, c=-1",
      "a=0, b=1, c=1",
      "a=0, b=1, c=-1"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "The quantity of heat needed to raise the temperature of a body by 1K is the:",
    options: [
      "Heat capacity",
      "Internal energy",
      "Specific heat capacity",
      "Latent heat"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "The melting point of a substance is equivalent to its:",
    options: [
      "Vapor Pressure",
      "Solidification Temperature",
      "Liquidification Temperature",
      "Solidification Pressure"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The temperature at which air is just saturated by the water vapor present is the:",
    options: ["Boiling point", "Ice point", "Saturation point", "Dew point"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "Heat transfer by convection in a liquid is due to the:",
    options: [
      "Latent heat of vaporization",
      "Increased molecular vibration",
      "Variation of density",
      "Expansion of the liquid"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Distance between crests is 15cm and velocity is 300 m/s. Calculate frequency:",
    options: [
      "2.0 x 10^2 Hz",
      "4.5 x 10^3 Hz",
      "2.0 x 10^3 Hz",
      "4.5 x 10^2 Hz"
    ],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.0 x 10^3 Hz  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Boy receives an echo 0.8s later. How far is he from the hill? (v = 330 m/s)",
    options: ["528m", "66m", "132m", "264m"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 132m  ✓ (Option C)''',
  ),
  Question(
    questionText:
        "Object 10m from pinhole camera of length 25cm. Calculate magnification:",
    options: ["2.5 x 10^-2", "2.5 x 10^-1", "2.5 x 10^1", "2.5 x 10^2"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.5 x 10^-2  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Focal length is 2.0cm. If object is 8.0cm from mirror, the image is at:",
    options: ["2.7cm", "2.0cm", "2.3cm", "2.67cm"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.67cm  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "In a compound microscope, the objective and eyepiece focal lengths are:",
    options: ["Long", "Short", "The same", "At infinity"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "When a telescope is in normal use, the final image is at:",
    options: [
      "The focus",
      "The radius of curvature",
      "The near point",
      "Infinity"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "When a negative rod is brought near the cap of a positively charged electroscope, the leaf:",
    options: [
      "Collapses",
      "Collapses and diverges",
      "Diverges",
      "Remains the same"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "What charge is stored in a 0.1F capacitor when 10V is connected across it?",
    options: ["1C", "5C", "4C", "2C"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1C  ✓ (Option A)''',
  ),
  Question(
    questionText: "Maximum power transfer occurs when external resistance is:",
    options: [
      "Twice the internal resistance",
      "The same as the internal resistance",
      "Greater than the internal resistance",
      "Less than the internal resistance"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "Length 4m, area 0.8 mm², resistance 60Ω. Find the resistivity:",
    options: [
      "5.3 x 10^-7 Ωm",
      "3.0 x 10^-5 Ωm",
      "1.2 x 10^-5 Ωm",
      "1.2 x 10^-6 Ωm"
    ],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1.2 x 10^-5 Ωm  ✓ (Option C)''',
  ),
  Question(
    questionText: "Electrical companies measure energy consumption in:",
    options: ["W", "kWh", "Wh", "J"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "What is the best method of demagnetizing a steel bar magnet?",
    options: [
      "Hammering",
      "Heating it",
      "Rough handling it",
      "Solenoid method"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "The magnitude of the angle of dip at the equator is:",
    options: ["360°", "0°", "90°", "180°"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A device that converts electrical energy into mechanical energy is:",
    options: ["A generator", "A motor", "A transformer", "A battery"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The temperature at which all molecular motion is presumed to cease is:",
    options: ["0°C", "273K", "-273°C", "100°C"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The pressure exerted by a gas is primarily due to:",
    options: [
      "The weight of the gas",
      "Collisions of molecules with the walls of the container",
      "The size of the molecules",
      "The attraction between molecules"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "Which law states that the current flowing through a conductor is directly proportional to the potential difference across it at constant temperature?",
    options: ["Lenz's law", "Ohm's law", "Faraday's law", "Boyle's law"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The property of a material to return to its original shape after the removal of a deforming force is:",
    options: ["Plasticity", "Malleability", "Elasticity", "Ductility"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The time taken for one complete oscillation of a simple pendulum is its:",
    options: ["Frequency", "Amplitude", "Period", "Wavelength"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Which of the following instruments is used to measure electric current?",
    options: ["Voltmeter", "Ammeter", "Ohmmeter", "Galvanometer"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The resistance of an ideal ammeter should be:",
    options: ["Zero", "Infinite", "1 Ohm", "100 Ohms"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = Zero  ✓ (Option A)''',
  ),
  Question(
    questionText: "Sound waves cannot travel through:",
    options: ["Steel", "Water", "Air", "Vacuum"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "The property of a body to remain in its state of rest or uniform motion in a straight line unless acted upon by an external force is:",
    options: ["Velocity", "Inertia", "Momentum", "Impulse"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The work done in moving a unit positive charge from one point to another in an electric field is the:",
    options: [
      "Electric current",
      "Electric potential difference",
      "Capacitance",
      "Electric intensity"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A 50g metal at 100°C is placed in 200g of water at 20°C. If the final temperature is 22°C, calculate the specific heat capacity of the metal (c_water = 4200 J/kg·K):",
    options: ["430.8 J/kg·K", "450.2 J/kg·K", "512.4 J/kg·K", "410.5 J/kg·K"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 430.8 J/kg·K  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Which of the following instruments is used to measure the relative humidity of the air?",
    options: ["Hydrometer", "Hygrometer", "Barometer", "Thermometer"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "In a nuclear reactor, the purpose of the control rods is to:",
    options: [
      "Cool the reactor",
      "Absorb neutrons to regulate the reaction",
      "Speed up the neutrons",
      "Shield the workers from radiation"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The maximum displacement of a particle from its equilibrium position in a wave motion is called:",
    options: ["Wavelength", "Period", "Amplitude", "Frequency"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "An electric motor converts:",
    options: [
      "Mechanical energy to electrical energy",
      "Electrical energy to mechanical energy",
      "Chemical energy to electrical energy",
      "Heat energy to mechanical energy"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Which of the following materials is a good insulator?",
    options: ["Copper", "Aluminum", "Glass", "Iron"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The image formed by a plane mirror is:",
    options: [
      "Real, inverted, and same size",
      "Virtual, erect, and same size",
      "Real, erect, and magnified",
      "Virtual, inverted, and diminished"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The pressure in a liquid at a given depth:",
    options: [
      "Increases with the surface area",
      "Decreases with the density of the liquid",
      "Acts equally in all directions",
      "Is independent of the acceleration due to gravity"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Which of the following is a unit of power?",
    options: ["Joule", "Newton", "Watt", "Ampere"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The speed of sound is highest in:",
    options: ["Air", "Water", "Steel", "Vacuum"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A converging lens has a focal length of 15cm. To produce an image at infinity, the object must be placed at:",
    options: ["7.5cm", "15cm", "30cm", "45cm"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 15cm  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The process by which a substance changes directly from solid to gas is:",
    options: ["Evaporation", "Condensation", "Sublimation", "Melting"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Which of the following is an example of a scalar quantity?",
    options: ["Velocity", "Force", "Energy", "Acceleration"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The heat from the sun reaches the earth primarily by:",
    options: ["Conduction", "Convection", "Radiation", "Diffusion"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A simple pendulum has a period of 2.0s. If the mass of the bob is doubled, the new period will be:",
    options: ["1.0s", "2.0s", "4.0s", "1.4s"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.0s  ✓ (Option B)''',
  ),
  Question(
    questionText: "In a series circuit, if one bulb blows out:",
    options: [
      "The others stay lit",
      "The others become brighter",
      "All the bulbs go out",
      "The voltage increases"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The bending of light as it passes the edge of an obstacle is known as:",
    options: ["Reflection", "Refraction", "Diffraction", "Interference"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The relationship between the frequency (f), wavelength (λ), and velocity (v) of a wave is:",
    options: ["v = f/λ", "v = fλ", "f = vλ", "λ = fv"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Which of the following particles has a negative charge?",
    options: ["Proton", "Neutron", "Electron", "Alpha particle"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The unit of electrical resistance is:",
    options: ["Volt", "Ohm", "Coulomb", "Farad"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A device used to store electric charge is a:",
    options: ["Resistor", "Transistor", "Capacitor", "Inductor"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The force between two charged bodies is governed by:",
    options: ["Newton's law", "Ohm's law", "Coulomb's law", "Pascal's law"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Which of the following is a primary source of light?",
    options: ["The Moon", "The Sun", "A Mirror", "A Planet"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The ratio of the sine of the angle of incidence to the sine of the angle of refraction is:",
    options: [
      "Critical angle",
      "Refractive index",
      "Magnification",
      "Power of the lens"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A force of 10N acts on a body of mass 2kg for 5s. The change in momentum is:",
    options: ["10 kg·m/s", "25 kg·m/s", "50 kg·m/s", "100 kg·m/s"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 50 kg·m/s  ✓ (Option C)''',
  ),
  Question(
    questionText: "The energy stored in a stretched spring is:",
    options: [
      "Kinetic energy",
      "Chemical energy",
      "Elastic potential energy",
      "Thermal energy"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Which of the following is a vector quantity?",
    options: ["Time", "Speed", "Weight", "Temperature"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "An instrument used to measure very high temperatures is:",
    options: ["Clinical thermometer", "Pyrometer", "Hygrometer", "Barometer"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The SI unit of magnetic flux is:",
    options: ["Tesla", "Weber", "Ampere", "Henry"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A stone is thrown horizontally from a cliff. Its vertical velocity:",
    options: [
      "Remains constant",
      "Decreases with time",
      "Increases with time",
      "Is zero throughout"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The phenomenon of the persistent sound after the source has stopped is:",
    options: ["Echo", "Resonance", "Reverberation", "Doppler effect"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Which of the following colors of light has the longest wavelength?",
    options: ["Blue", "Green", "Yellow", "Red"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "In a hydraulic system, a small force applied to a small piston produces a:",
    options: [
      "Smaller force on a larger piston",
      "Larger force on a larger piston",
      "Larger force on a smaller piston",
      "Smaller force on a smaller piston"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The work done by a force of 50N in moving an object through 10m in the direction of the force is:",
    options: ["5J", "60J", "500J", "5000J"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 500J  ✓ (Option C)''',
  ),
  Question(
    questionText: "A transistor acts as a switch when it is:",
    options: [
      "Forward biased only",
      "Reverse biased only",
      "Either fully on or fully off",
      "Operated in the linear region"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The number of oscillations per second is the:",
    options: ["Period", "Frequency", "Amplitude", "Phase"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Which of the following waves cannot be polarized?",
    options: ["Light waves", "Radio waves", "Sound waves", "X-rays"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The law of conservation of energy states that energy can:",
    options: [
      "Be created but not destroyed",
      "Be destroyed but not created",
      "Neither be created nor destroyed",
      "Be created and destroyed in nuclear reactions"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The period of a satellite orbiting very close to the surface of a planet of density ρ is proportional to:",
    options: ["ρ", "ρ⁻¹/²", "ρ¹/²", "ρ²"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A 0.05kg lead bullet at 100 m/s strikes a target. If the heat produced is shared equally, calculate the rise in temperature of the bullet (c = 160 J/kg·K):",
    options: ["15.6°C", "31.3°C", "62.5°C", "93.8°C"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 15.6°C  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Which of the following is the most suitable material for making the core of an electromagnet?",
    options: ["Steel", "Soft iron", "Aluminum", "Copper"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The phenomenon of interference is a proof of the:",
    options: [
      "Particle nature of light",
      "Wave nature of light",
      "Transverse nature of light",
      "Longitudinal nature of light"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "An alternating current is represented by I = 20 sin(100πt). The frequency of the current is:",
    options: ["100 Hz", "50 Hz", "25 Hz", "20 Hz"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 50 Hz  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The half-life of an element is 8 days. What percentage of the element will decay in 24 days?",
    options: ["87.5%", "75%", "25%", "12.5%"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 87.5%  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Which of the following is used to measure the rate of flow of a liquid?",
    options: ["Manometer", "Venturimeter", "Pitot tube", "Hydrometer"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The frequency of a vibrating string can be increased by:",
    options: [
      "Increasing the length",
      "Increasing the tension",
      "Increasing the mass per unit length",
      "Decreasing the tension"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A ray of light is incident on a plane mirror at an angle of 30° to the mirror surface. What is the angle of deviation?",
    options: ["30°", "60°", "120°", "150°"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 60°  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The escape velocity from Earth is 11 km/s. What is it for a planet with double the radius and double the mean density of Earth?",
    options: ["22 km/s", "11 km/s", "44 km/s", "31.1 km/s"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 22 km/s  ✓ (Option A)''',
  ),
  Question(
    questionText: "Which of the following is an intrinsic semiconductor?",
    options: ["Phosphorus", "Boron", "Germanium", "Arsenic"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The force of attraction between the moon and the earth is:",
    options: ["Electrostatic", "Magnetic", "Gravitational", "Nuclear"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "For a cell of internal resistance r and external resistance R, the condition for maximum power dissipation in R is:",
    options: ["R = r", "R = r/2", "R = 2r", "R = 0"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = R = r  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "In a Young's double-slit experiment, if the separation between the slits is halved, the fringe width:",
    options: ["Is halved", "Is doubled", "Remains the same", "Is quadrupled"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Which of the following is a fundamental unit?",
    options: ["Newton", "Watt", "Ampere", "Joule"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The coefficient of linear expansion of a metal is α. Its coefficient of volume expansion is:",
    options: ["α/3", "2α", "3α", "α²"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A body of mass 5kg is acting upon by a force of 10N. What is the acceleration?",
    options: ["2 m/s²", "0.5 m/s²", "50 m/s²", "5 m/s²"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2 m/s²  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "The energy required to remove an electron from the surface of a metal is the:",
    options: [
      "Ionization energy",
      "Work function",
      "Binding energy",
      "Potential energy"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Which of the following is a byproduct of nuclear fission?",
    options: ["Helium", "Neutrons", "Protons", "Positrons"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The focal length of a plane mirror is:",
    options: ["Zero", "Infinity", "10cm", "100cm"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A girl of 50kg climbs a staircase of height 5m in 10s. Her power output is (g = 10 m/s²):",
    options: ["2500 W", "500 W", "250 W", "50 W"],
    correctAnswerIndex: 2,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 250 W  ✓ (Option C)''',
  ),
  Question(
    questionText: "The unit of luminous intensity is:",
    options: ["Lumen", "Lux", "Candela", "Watt"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "In a longitudinal wave, the distance between a compression and the next rarefaction is:",
    options: ["λ/4", "λ/2", "λ", "2λ"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A magnetic field is produced by:",
    options: [
      "Stationary charges",
      "Moving charges",
      "Only magnets",
      "Electric dipoles"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The resistivity of a wire depends on its:",
    options: ["Length", "Area of cross-section", "Material", "Resistance"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "An object is placed at the center of curvature of a concave mirror. The image is:",
    options: [
      "Real and diminished",
      "Real and same size",
      "Virtual and magnified",
      "Virtual and same size"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The frequency is 500 Hz and velocity is 350 m/s. The distance between two points 60° out of phase is:",
    options: ["0.70m", "0.12m", "0.35m", "0.06m"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.12m  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "Which of the following instruments works on the principle of mutual induction?",
    options: ["Induction coil", "Generator", "Motor", "Galvanometer"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "The temperature of a gas is a measure of its:",
    options: [
      "Average potential energy",
      "Average kinetic energy",
      "Total energy",
      "Pressure"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The rays that are not electromagnetic in nature are:",
    options: ["X-rays", "Gamma rays", "Beta rays", "Light rays"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The resistance of a conductor is 10Ω at 0°C and 15Ω at 100°C. Its temperature coefficient of resistance is:",
    options: ["0.005 /K", "0.05 /K", "0.5 /K", "0.0005 /K"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.005 /K  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "What type of reaction is represented by the equation 2/1 X + 2/1 X -> 4/2 Y + 1/0 n + energy?",
    options: ["Ionization", "Fusion", "Fission", "Chain"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = Fusion  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "When an atom undergoes a beta decay, the atomic number of the nucleus:",
    options: [
      "Remains unchanged",
      "Decreases by one",
      "Increases by one",
      "Becomes zero"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "Calculate the mass of copper deposited when a current of 4A passes for 2 hours (z = 3.3 x 10^-7 kg/C):",
    options: [
      "2.9 x 10^5 kg",
      "9.5 x 10^-7 kg",
      "9.5 x 10^-3 kg",
      "2.38 x 10^-3 kg"
    ],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.38 x 10^-3 kg  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "Which gas produces a pink coloured light in a discharge tube?",
    options: ["Mercury", "Argon", "Air", "Neon"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "When 210/82 Pb decays to 206/80 Hg, it emits:",
    options: [
      "two alpha and two beta particles",
      "an alpha particle",
      "one beta particle",
      "one alpha and one beta particle"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "In a common emitter configuration, the output voltage is usually taken through the:",
    options: ["Resistor", "Base", "Collector", "Emitter"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A piece of rubber 10cm long stretches 6mm when a load is hung. What is the strain?",
    options: ["6 x 10^-3", "6", "60", "6.0 x 10^-2"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 6.0 x 10^-2  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "Speed of light in air is 3.0 x 10^8 m/s. Its speed in glass (n=1.65) is:",
    options: [
      "1.82 x 10^8 m/s",
      "3.00 m/s",
      "4.95 x 10^8 m/s",
      "1.65 x 10^8 m/s"
    ],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1.82 x 10^8 m/s  ✓ (Option A)''',
  ),
  Question(
    questionText: "Longitudinal waves do not exhibit:",
    options: ["refraction", "polarization", "diffraction", "reflection"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A device that converts sound energy into electrical energy is:",
    options: [
      "the horn of a car",
      "the telephone earpiece",
      "a loudspeaker",
      "a microphone"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "A good calorimeter should be of:",
    options: [
      "low specific heat capacity and low heat conductivity",
      "high specific heat capacity and low heat conductivity",
      "high specific heat capacity and high heat conductivity",
      "low specific heat capacity and high heat conductivity"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "Which of the following is most strongly deflected by a magnetic field?",
    options: ["beta-particles", "alpha-particles", "gamma-rays", "X-rays"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "The surface of water is not horizontal at the glass-water interface due to:",
    options: ["friction", "surface tension", "viscosity", "evaporation"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A dynamo primarily converts:",
    options: [
      "potential energy into kinetic",
      "electrical energy into kinetic",
      "mechanical energy into electrical",
      "kinetic energy into potential"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "A calibrated potentiometer measures e.m.f. accurately because:",
    options: [
      "internal resistance of the cell is small",
      "it takes no current from the cell at balance",
      "it has a linear scale",
      "its resistance is less than a voltmeter"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Which of the following is a vector?",
    options: [
      "Electric charge",
      "Electric potential difference",
      "Electric field",
      "Electrical capacitance"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "The photocell works on the principle of the:",
    options: [
      "voltaic cell",
      "photographic plate",
      "emission of protons",
      "emission of electrons by incident radiation"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "When an atom loses or gains an electron, it becomes:",
    options: ["an ion", "an electron", "a neutron", "a proton"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "Which characteristic of a wave is used in the measurement of the depth of the sea?",
    options: ["Diffraction", "Reflection", "Refraction", "Interference"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "Which of the following are produced after a nuclear fusion process?",
    options: [
      "One heavy nucleus",
      "Neutrons",
      "Protons",
      "One heavy nucleus and Energy"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "A soot-covered kettle cools faster than a polished one because:",
    options: [
      "they cool at the same rate",
      "polished surfaces conduct better",
      "soot is a good radiator of heat",
      "of heat convection"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Total eclipse of the sun occurs when the:",
    options: [
      "moon is between the sun and the earth",
      "sun is between the moon and the earth",
      "earth is between the moon and the sun",
      "ozone layer is threatened"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "Which pair of colours gives the widest separation in the white light spectrum?",
    options: [
      "Green and Yellow",
      "Red and violet",
      "Red and indigo",
      "Yellow and violet"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "In simple harmonic motion, which of these are in phase?",
    options: [
      "Displacement and velocity",
      "Displacement and force",
      "Velocity and acceleration",
      "Force and acceleration"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "A 0.5N metre rule is pivoted at 30cm. Where should 2N be placed from the pivot to balance?",
    options: ["95cm", "5cm", "20cm", "25cm"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 5cm  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "Solid weighs 10N in air, 6N in water, 7N in liquid X. Relative density of X is:",
    options: ["0.75", "1.33", "1.67", "0.70"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.75  ✓ (Option A)''',
  ),
  Question(
    questionText: "The process of energy production in the sun is:",
    options: [
      "nuclear fission",
      "nuclear fusion",
      "electron collision",
      "radioactivity decay"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The particle used to trigger nuclear fission in a reactor is:",
    options: ["electron", "Photon", "proton", "Neutron"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "Uncertainty in position is 5 x 10^-10 m. Uncertainty in momentum is (h/4pi):",
    options: [
      "1.05 x 10^-25 Ns",
      "3.30 x 10^-44 Ns",
      "1.32 x 10^-44 Ns",
      "3.30 x 10^-24 Ns"
    ],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1.05 x 10^-25 Ns  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "Change in volume when 450kg of ice melts (density: ice=900, water=1000):",
    options: ["0.50 m^3", "0.45 m^3", "4.50 m^3", "0.05 m^3"],
    correctAnswerIndex: 3,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 0.05 m^3  ✓ (Option D)''',
  ),
  Question(
    questionText:
        "When impurities (doping) are added to a semiconductor, its conductivity increases and resistance:",
    options: [
      "decreases",
      "increases then decreases",
      "increases",
      "remains constant"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "The process through which free electrons leave a hot metal surface is:",
    options: [
      "photo emission",
      "thermionic emission",
      "photon emission",
      "electron emission"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "A pure spectrum could be achieved using a:",
    options: [
      "Triangular prism only",
      "Triangular prism with two concave lens",
      "Glass prism with a pin",
      "Triangular prism with two convex lens"
    ],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "A short chain is attached to the back of a petrol tanker to:",
    options: [
      "Conduct excess charges to the earth",
      "Ensure the balancing of the tanker",
      "Caution the driver",
      "Generate more friction"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "A perfect emitter or absorber of radiant energy is a:",
    options: ["White body", "Red body", "Conductor", "Black body"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "An electric lamp (240V, 60W) operates for an hour. Energy generated is:",
    options: [
      "3.86 x 10^5 J",
      "2.16 x 10^5 J",
      "1.80 x 10^4 J",
      "3.56 x 10^5 J"
    ],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 2.16 x 10^5 J  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "In comparing the camera and human eye, the film functions as the:",
    options: ["Iris", "Pupil", "Retina", "Cornea"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Under which conditions do gases conduct electricity?",
    options: [
      "Low pressure and high p.d",
      "Low pressure and high p.d",
      "Low pressure and low p.d",
      "High pressure and high p.d"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "A radioactive substance has a half-life of 20 hours. What fraction of the original radioactive atoms will remain after 80 hours?",
    options: ["1/32", "1/16", "1/8", "1/4"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 1/16  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "The process of adding impurity to an intrinsic semiconductor to improve its conductivity is known as:",
    options: ["Doping", "Annealing", "Transmutation", "Purification"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "Which of the following is the correct relation between the displacement (x) and acceleration (a) of a particle performing simple harmonic motion?",
    options: ["a = w^2x", "a = -w^2x", "v = wx", "v = -w^2x"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The boiling point of a liquid such as water depends on:",
    options: [
      "The volume of the liquid",
      "The external pressure",
      "The nature of the container",
      "The mass of the liquid"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "An electric heater rated 1kW is used to heat 2kg of water for 5 minutes. Calculate the rise in temperature (c = 4200 J/kg K):",
    options: ["35.7 C", "71.4 C", "17.9 C", "8.4 C"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 35.7 C  ✓ (Option A)''',
  ),
  Question(
    questionText: "When a piece of metal is heated, its electrical resistance:",
    options: [
      "increases",
      "decreases",
      "remains constant",
      "increases then decreases"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "The instrument used for comparing the luminous intensity of two sources of light is:",
    options: ["Photometer", "Spectrometer", "Hygrometer", "Radiometer"],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "A satellite in a circular orbit around the earth stays in orbit because:",
    options: [
      "The gravitational force provides the centripetal force",
      "The sun's gravity pulls it",
      "There is no air resistance",
      "It is beyond the earth's gravitational field"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "Which of the following is a second-class lever?",
    options: ["Crowbar", "Wheelbarrow", "Pair of scissors", "Pliers"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The principle of operation of an optical fiber is:",
    options: [
      "Total internal reflection",
      "Refraction",
      "Diffraction",
      "Polarization"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText: "A transformer is used to:",
    options: [
      "Change the value of an alternating voltage",
      "Convert d.c. to a.c.",
      "Change the value of a direct current",
      "Store electrical energy"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "The fundamental frequency of a closed pipe is 100Hz. What is the frequency of the next possible note (first overtone)?",
    options: ["200Hz", "300Hz", "400Hz", "500Hz"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 300Hz  ✓ (Option B)''',
  ),
  Question(
    questionText:
        "Which of the following mirrors can produce a real, inverted image of the same size as the object?",
    options: [
      "Convex mirror",
      "Plane mirror",
      "Concave mirror",
      "Parabolic mirror"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The process of using an electric current to coat one metal with another is:",
    options: [
      "Electrolysis",
      "Electroplating",
      "Electrification",
      "Ionization"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "In a p-type semiconductor, the majority charge carriers are:",
    options: ["Electrons", "Holes", "Neutrons", "Protons"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The unit of magnetic flux density is:",
    options: ["Weber", "Tesla", "Henry", "Farad"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "An object is placed 20cm from a converging lens of focal length 10cm. The image distance is:",
    options: ["10cm", "20cm", "30cm", "40cm"],
    correctAnswerIndex: 1,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = 20cm  ✓ (Option B)''',
  ),
  Question(
    questionText: "Which of the following radiations is the most penetrating?",
    options: [
      "Alpha particles",
      "Beta particles",
      "Gamma rays",
      "Visible light"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "A hydraulic jack works on the principle of:",
    options: [
      "Archimedes principle",
      "Bernoulli principle",
      "Pascal law",
      "Hooke law"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "The change in the direction of a wave as it passes from one medium to another is called:",
    options: ["Reflection", "Refraction", "Diffraction", "Interference"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "The power of a lens is measured in:",
    options: ["Watts", "Joules", "Dioptres", "Metres"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "Which of the following is a non-renewable source of energy?",
    options: ["Solar energy", "Wind energy", "Nuclear energy", "Tidal energy"],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText:
        "When light passes through a narrow slit, it spreads out. This phenomenon is called:",
    options: ["Dispersion", "Polarization", "Refraction", "Diffraction"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText:
        "An object moves with a constant speed in a straight line. The net force acting on it is:",
    options: ["Constant and non-zero", "Zero", "Increasing", "Decreasing"],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText:
        "The heat required to change 1kg of a substance from solid to liquid at its melting point is:",
    options: [
      "Specific heat capacity",
      "Latent heat of vaporization",
      "Latent heat of fusion",
      "Heat capacity"
    ],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: "A step-down transformer has:",
    options: [
      "More turns in the primary than the secondary",
      "More turns in the secondary than the primary",
      "Equal turns in both",
      "Only one coil"
    ],
    correctAnswerIndex: 0,
  ),
  Question(
    questionText:
        "The phenomenon where an e.m.f. is induced in a coil due to a change in current in a neighboring coil is:",
    options: [
      "Self-induction",
      "Mutual induction",
      "Capacitance",
      "Resistance"
    ],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: "Which of the following is not a primary colour of light?",
    options: ["Red", "Green", "Blue", "Yellow"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "The velocity of light is maximum in:",
    options: ["Glass", "Water", "Air", "Vacuum"],
    correctAnswerIndex: 3,
  ),
  Question(
    questionText: "A simple machine with a velocity ratio of 1 is a:",
    options: ["Fixed pulley", "Movable pulley", "Lever", "Inclined plane"],
    correctAnswerIndex: 0,
    isCalculative: true,
    explanation: '''Step-by-Step Explanation:
  1. Identify the given parameters from the question.
  2. Apply the relevant physics formula (e.g., Kinematics, Electricity, or Mechanics).
  3. Substitute the values and solve for the unknown variable.
  4. Ensure units are consistent (using g = 10 m/s² where applicable).

∴ Final Answer = Fixed pulley  ✓ (Option A)''',
  ),
  Question(
    questionText:
        "In the nuclear reaction 14/7 N + 4/2 He -> 17/8 O + 1/1 H, the particle 4/2 He is:",
    options: [
      "An alpha particle",
      "A beta particle",
      "A gamma ray",
      "A neutron"
    ],
    correctAnswerIndex: 0,
  ),
];
