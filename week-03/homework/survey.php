<?php
session_start();

// Only registered users may see this page
if (empty($_SESSION['user'])) {
    header('Location: register.php');
    exit;
}

$languages = ['PHP', 'JavaScript', 'Python', 'Java', 'C++', 'Other'];
$levels    = ['Beginner', 'Intermediate', 'Advanced'];
$topics    = ['Web Development', 'Mobile Apps', 'Data Science', 'Cybersecurity', 'AI/ML'];
$errors    = [];

$language  = (string) ($_POST['language'] ?? '');
$level     = (string) ($_POST['level'] ?? '');
// Keep only values that are in our list
$interests = array_values(array_intersect($topics, (array) ($_POST['interests'] ?? [])));

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!in_array($language, $languages, true)) {
        $errors['language'] = 'Please choose a language.';
    }
    if (!in_array($level, $levels, true)) {
        $errors['level'] = 'Please choose your experience level.';
    }
    if (!$interests) {
        $errors['interests'] = 'Please select at least one interest.';
    }

    if (!$errors) {
        // Merge the survey answers into the existing session
        $_SESSION = array_merge($_SESSION, [
            'survey' => ['language' => $language, 'level' => $level, 'interests' => $interests],
        ]);
        header('Location: summary.php');
        exit;
    }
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
    <title>Survey</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<main>
    <h1>Short survey</h1>
    <form method="post" action="survey.php">
        <p class="field">
            <label class="title" for="language">Favorite programming language</label>
            <select id="language" name="language" required>
                <option value="">Choose one</option>
                <?php foreach ($languages as $option): ?>
                    <option value="<?= $option ?>" <?= $language === $option ? 'selected' : '' ?>><?= $option ?></option>
                <?php endforeach; ?>
            </select>
            <?= error($errors, 'language') ?>
        </p>
        <fieldset class="field">
            <legend>Experience level</legend>
            <?php foreach ($levels as $option): ?>
                <label class="choice">
                    <input type="radio" name="level" value="<?= $option ?>" <?= $level === $option ? 'checked' : '' ?> required>
                    <?= $option ?>
                </label>
            <?php endforeach; ?>
            <?= error($errors, 'level') ?>
        </fieldset>
        <fieldset class="field">
            <legend>Interests</legend>
            <?php foreach ($topics as $option): ?>
                <label class="choice">
                    <input type="checkbox" name="interests[]" value="<?= $option ?>" <?= in_array($option, $interests, true) ? 'checked' : '' ?>>
                    <?= $option ?>
                </label>
            <?php endforeach; ?>
            <?= error($errors, 'interests') ?>
        </fieldset>
        <button type="submit">Submit survey</button>
    </form>
</main>
</body>
</html>
