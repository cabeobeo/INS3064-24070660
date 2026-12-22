<?php
// Exercise 3: Simple Calculator
$num1 = 25;
$num2 = 7;

$results = [
    "Addition"       => ["$num1 + $num2", $num1 + $num2],
    "Subtraction"    => ["$num1 − $num2", $num1 - $num2],
    "Multiplication" => ["$num1 × $num2", $num1 * $num2],
    // Dividing by zero is an error, so check first
    "Division"       => ["$num1 ÷ $num2", $num2 != 0 ? round($num1 / $num2, 2) : "Cannot divide by zero"],
];
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Simple Calculator</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; display: flex; justify-content: center; align-items: center; padding: 20px; }
        .card { background: white; border-radius: 15px; padding: 40px; box-shadow: 0 15px 35px rgba(0,0,0,0.2); max-width: 400px; width: 100%; text-align: center; }
        h1 { color: #333; margin-bottom: 5px; }
        .subtitle { color: #666; margin-bottom: 20px; }
        .info { text-align: left; }
        .info-item { padding: 10px 0; border-bottom: 1px solid #eee; display: flex; justify-content: space-between; gap: 12px; }
        .info-item:last-child { border-bottom: none; }
        .label { color: #888; }
        .value { color: #333; font-weight: 500; overflow-wrap: anywhere; }
    </style>
</head>
<body>
    <div class="card">
        <h1>Simple Calculator</h1>
        <p class="subtitle">First number: <?php echo $num1; ?>, second number: <?php echo $num2; ?></p>
        <div class="info">
            <?php foreach ($results as $name => [$expression, $result]): ?>
                <div class="info-item">
                    <span class="label"><?php echo $name; ?></span>
                    <span class="value"><?php echo "$expression = $result"; ?></span>
                </div>
            <?php endforeach; ?>
        </div>
    </div>
</body>
</html>
