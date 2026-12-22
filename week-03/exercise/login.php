<?php
// Exercise 3: Login Form
session_start();
$_SESSION["failed"] = $_SESSION["failed"] ?? 0;
$message = $class = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $username = trim($_POST["username"] ?? "");
    $password = $_POST["password"] ?? "";

    if ($username === "admin" && $password === "123456") {
        $message = "Login successful!";
        $class = "success";
        $_SESSION["failed"] = 0;
    } else {
        $_SESSION["failed"]++;
        $message = "Login failed: wrong username or password.";
        $class = "error";
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="card">
    <h1>Login</h1>
    <p class="<?php echo $class; ?>"><?php echo $message; ?></p>
    <form method="post">
        <label>Username <input type="text" name="username" required></label>
        <label>Password <input type="password" name="password" required></label>
        <button type="submit">Log in</button>
    </form>
    <p>Failed attempts: <?php echo $_SESSION["failed"]; ?></p>
</div>
</body>
</html>
