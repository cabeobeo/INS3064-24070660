<?php
// Exercise 1: Contact Form
$name = $email = $phone = $message = "";
$errors = [];
$success = false;

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $name    = trim($_POST["name"] ?? "");
    $email   = trim($_POST["email"] ?? "");
    $phone   = trim($_POST["phone"] ?? "");
    $message = trim($_POST["message"] ?? "");

    if ($name == "") $errors[] = "Full name is required.";
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) $errors[] = "Please enter a valid email.";
    if (!preg_match('/^[0-9]{9,11}$/', $phone)) $errors[] = "Phone number must be 9 to 11 digits.";
    if ($message == "") $errors[] = "Message is required.";

    if (!$errors) {
        $success = true;
        $name = $email = $phone = $message = "";
    }
}

// Escape user input to prevent XSS
function e($text) { return htmlspecialchars($text); }
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Form</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="card">
    <h1>Contact Us</h1>
    <?php if ($success): ?>
        <p class="success">Your message was sent successfully!</p>
    <?php endif; ?>
    <?php foreach ($errors as $error): ?>
        <p class="error"><?php echo $error; ?></p>
    <?php endforeach; ?>
    <form method="post" novalidate>
        <label>Full name <input type="text" name="name" value="<?php echo e($name); ?>"></label>
        <label>Email <input type="email" name="email" value="<?php echo e($email); ?>"></label>
        <label>Phone number <input type="tel" name="phone" value="<?php echo e($phone); ?>"></label>
        <label>Message <textarea name="message" rows="4"><?php echo e($message); ?></textarea></label>
        <button type="submit">Send</button>
    </form>
</div>
</body>
</html>
