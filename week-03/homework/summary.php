<?php
session_start();

// "Start Over": clear the session and return to the first page
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['start_over'])) {
    session_unset();
    session_destroy();
    header('Location: register.php');
    exit;
}

// Both parts must exist
if (empty($_SESSION['user']) || empty($_SESSION['survey'])) {
    header('Location: register.php');
    exit;
}

$user   = $_SESSION['user'];
$survey = $_SESSION['survey'];

// The password is deliberately not displayed
$details = [
    'Full name'         => $user['name'],
    'Email'             => $user['email'],
    'Age'               => (string) $user['age'],
    'Gender'            => $user['gender'],
    'Favorite language' => $survey['language'],
    'Experience level'  => $survey['level'],
    'Interests'         => implode(', ', $survey['interests']),
];

function e(string $text): string
{
    return htmlspecialchars($text, ENT_QUOTES, 'UTF-8');
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Summary</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<main>
    <h1>Thank you, <?= e($user['name']) ?>!</h1>
    <dl>
        <?php foreach ($details as $label => $value): ?>
            <dt><?= $label ?></dt>
            <dd><?= e($value) ?></dd>
        <?php endforeach; ?>
    </dl>
    <form method="post" action="summary.php">
        <button type="submit" name="start_over" value="1">Start Over</button>
    </form>
</main>
</body>
</html>
