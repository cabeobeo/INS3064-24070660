<?php
session_start();

$errors  = [];
$genders = ['Male', 'Female', 'Other'];

// Keep what the user typed (passwords are never put back into the form)
$name   = trim((string) ($_POST['name'] ?? ''));
$email  = trim((string) ($_POST['email'] ?? ''));
$age    = trim((string) ($_POST['age'] ?? ''));
$gender = (string) ($_POST['gender'] ?? '');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $password = (string) ($_POST['password'] ?? '');
    $confirm  = (string) ($_POST['confirm'] ?? '');

    // Server-side validation
    if ($name === '') {
        $errors['name'] = 'Please enter your full name.';
    }
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors['email'] = 'Please enter a valid email address.';
    }
    if (strlen($password) < 6) {
        $errors['password'] = 'Password must have at least 6 characters.';
    }
    if ($confirm === '' || $confirm !== $password) {
        $errors['confirm'] = 'Passwords do not match.';
    }
    if (filter_var($age, FILTER_VALIDATE_INT, ['options' => ['min_range' => 10, 'max_range' => 100]]) === false) {
        $errors['age'] = 'Age must be a whole number from 10 to 100.';
    }
    if (!in_array($gender, $genders, true)) {
        $errors['gender'] = 'Please choose a gender.';
    }

    // All fields are valid: save to the session and go to the survey
    if (!$errors) {
        $_SESSION['user'] = [
            'name'          => $name,
            'email'         => $email,
            'password_hash' => password_hash($password, PASSWORD_DEFAULT),
            'age'           => (int) $age,
            'gender'        => $gender,
        ];
        unset($_SESSION['survey']); // A new registration needs a new survey
        header('Location: survey.php');
        exit;
    }
}

function e(string $text): string
{
    return htmlspecialchars($text, ENT_QUOTES, 'UTF-8');
}

function error(array $errors, string $field): string
{
    return isset($errors[$field]) ? '<span class="error">' . $errors[$field] . '</span>' : '';
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Registration</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<main>
    <h1>Register</h1>
    <form method="post" action="register.php">
        <p class="field">
            <label class="title" for="name">Full name</label>
            <input type="text" id="name" name="name" value="<?= e($name) ?>" required>
            <?= error($errors, 'name') ?>
        </p>
        <p class="field">
            <label class="title" for="email">Email</label>
            <input type="email" id="email" name="email" value="<?= e($email) ?>" required>
            <?= error($errors, 'email') ?>
        </p>
        <p class="field">
            <label class="title" for="password">Password</label>
            <input type="password" id="password" name="password" minlength="6" required>
            <?= error($errors, 'password') ?>
        </p>
        <p class="field">
            <label class="title" for="confirm">Confirm password</label>
            <input type="password" id="confirm" name="confirm" minlength="6" required>
            <?= error($errors, 'confirm') ?>
        </p>
        <p class="field">
            <label class="title" for="age">Age</label>
            <input type="number" id="age" name="age" min="10" max="100" value="<?= e($age) ?>" required>
            <?= error($errors, 'age') ?>
        </p>
        <fieldset class="field">
            <legend>Gender</legend>
            <?php foreach ($genders as $option): ?>
                <label class="choice">
                    <input type="radio" name="gender" value="<?= $option ?>" <?= $gender === $option ? 'checked' : '' ?> required>
                    <?= $option ?>
                </label>
            <?php endforeach; ?>
            <?= error($errors, 'gender') ?>
        </fieldset>
        <button type="submit">Register</button>
    </form>
</main>
</body>
</html>
