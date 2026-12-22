<?php
// Exercise 2: Calculator Form
$num1 = $_POST["num1"] ?? "";
$num2 = $_POST["num2"] ?? "";
$operation = $_POST["operation"] ?? "+";
$result = $error = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    if (!is_numeric($num1) || !is_numeric($num2)) {
        $error = "Please enter two valid numbers.";
    } elseif ($operation == "/" && $num2 == 0) {
        $error = "Cannot divide by zero.";
    } else {
        switch ($operation) {
            case "+": $result = $num1 + $num2; break;
            case "-": $result = $num1 - $num2; break;
            case "*": $result = $num1 * $num2; break;
            case "/": $result = $num1 / $num2; break;
            default:  $error = "Invalid operation.";
        }
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Calculator</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="card">
    <h1>Calculator</h1>
    <form method="post">
        <label>First number <input type="number" step="any" name="num1" value="<?php echo htmlspecialchars($num1); ?>" required></label>
        <label>Operation
            <select name="operation">
                <?php foreach (["+" => "Add", "-" => "Subtract", "*" => "Multiply", "/" => "Divide"] as $value => $label): ?>
                    <option value="<?php echo $value; ?>" <?php if ($operation == $value) echo "selected"; ?>><?php echo $label; ?></option>
                <?php endforeach; ?>
            </select>
        </label>
        <label>Second number <input type="number" step="any" name="num2" value="<?php echo htmlspecialchars($num2); ?>" required></label>
        <button type="submit">Calculate</button>
    </form>
    <?php if ($error): ?>
        <p class="error"><?php echo $error; ?></p>
    <?php elseif ($result !== ""): ?>
        <p class="success">Result: <?php echo $result; ?></p>
    <?php endif; ?>
</div>
</body>
</html>
