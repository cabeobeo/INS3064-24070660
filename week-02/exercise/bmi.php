<?php
// Exercise 1: BMI Calculator
$height = 1.70; // meters
$weight = 65;   // kg

$bmi = $weight / ($height ** 2);

if ($bmi < 18.5) {
    $assessment = "Underweight";
} elseif ($bmi < 25) {
    $assessment = "Normal";
} elseif ($bmi < 30) {
    $assessment = "Overweight";
} else {
    $assessment = "Obese";
}

echo "<h2>BMI Calculator</h2>";
echo "Height: $height m<br>";
echo "Weight: $weight kg<br>";
echo "BMI: " . number_format($bmi, 2) . "<br>";
echo "Assessment: <strong>$assessment</strong>";
