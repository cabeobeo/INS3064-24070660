<?php
// ===== Personal data (edit these values) =====
$familyName = "Nguyễn Thị";
$givenName  = " Thanh Hà";
$fullName   = $familyName . " " . $givenName;   // String concatenation
$studentId = "24070660";
$major     = "Management Information Systems";
$bio       = "I am a $major student who enjoys building things for the web. "
           . "I am learning PHP, and I like turning ideas into working pages."; // Interpolation

$education = [
    ["school" => "International School, Vietnam National University, Hanoi", "program" => "BSc in $major",       "years" => "2024 – present"],
    ["school" => "Your High School", "program" => "High school diploma", "years" => "2021 – 2024"],
];

// Skill name => self-assessed level
$skills = [
    "HTML5" => "Intermediate",
    "CSS3"  => "Intermediate",
    "PHP"   => "Beginner",
    "Git"   => "Beginner",
];

// Proficiency level => number of filled dots (out of 3)
$levelDots = ["Beginner" => 1, "Intermediate" => 2, "Advanced" => 3];

// Icon => hobby
$hobbies = ["📚" => "Reading", "🎮" => "Gaming", "📷" => "Photography"];

$lastUpdated = date('d M Y, H:i');

// Escape text before printing it into HTML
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
    <title><?= e("$fullName | Portfolio") ?></title>
    <style>
        :root { --ink: #172a3a; --teal: #0f6e6a; --mint: #e3f1ee; --sun: #f2b134; }
        * { box-sizing: border-box; }
        body { margin: 0; padding: 24px 16px; background: var(--mint); color: var(--ink);
               font: 16px/1.6 "Segoe UI", Verdana, sans-serif; }
        .page { max-width: 760px; margin: 0 auto; }
        header { display: flex; flex-wrap: wrap; gap: 24px; align-items: center;
                 background: var(--ink); color: #fff; padding: 32px; border-radius: 16px;
                 border-bottom: 8px solid var(--sun); }
        header div:last-child { flex: 1 1 280px; }
        .photo { width: 120px; height: 120px; border-radius: 50%; border: 3px dashed var(--sun);
                 display: grid; place-items: center; font-size: 48px; }
        h1 { margin: 0; color: var(--sun); line-height: 1.2; }
        h2 { margin-top: 0; color: var(--teal); }
        section { background: #fff; padding: 24px 32px; margin-top: 20px; border-radius: 12px; }
        ul { list-style: none; margin: 0; padding: 0; }
        .timeline li { border-left: 3px solid var(--teal); padding-left: 16px; margin-bottom: 16px; }
        .skills li { display: flex; flex-wrap: wrap; justify-content: space-between; padding: 6px 0; }
        .dots { color: var(--teal); letter-spacing: 3px; }
        .hobbies { display: flex; flex-wrap: wrap; gap: 12px; }
        .hobbies li { background: var(--mint); padding: 8px 16px; border-radius: 20px; }
        footer { text-align: center; margin-top: 20px; font-size: 14px; }
        img.photo { object-fit: cover; border-style: solid; }
    </style>
</head>
<body>
<div class="page">

    <!-- Personal information -->
    <header>
        <img class="photo" src="photo.png" alt="Profile photo of <?= e($fullName) ?>">
        <div>
            <h1><?= e($fullName) ?></h1>
            <p><?= e("Student ID: " . $studentId) ?></p>
            <p><?= e($bio) ?></p>
        </div>
    </header>

    <main>
        <!-- Education history -->
        <section>
            <h2>🎓 Education</h2>
            <ul class="timeline">
                <?php foreach ($education as $entry): ?>
                    <li>
                        <strong><?= e($entry["school"]) ?></strong><br>
                        <?= e("{$entry['program']} ({$entry['years']})") ?>
                    </li>
                <?php endforeach; ?>
            </ul>
        </section>

        <!-- Technical skills -->
        <section>
            <h2>💻 Technical skills</h2>
            <ul class="skills">
                <?php foreach ($skills as $skill => $level): ?>
                    <li>
                        <span><?= e($skill) ?></span>
                        <span>
                            <?= e($level) ?>
                            <span class="dots" aria-hidden="true"><?= str_repeat("●", $levelDots[$level]) . str_repeat("○", 3 - $levelDots[$level]) ?></span>
                        </span>
                    </li>
                <?php endforeach; ?>
            </ul>
        </section>

        <!-- Hobbies and interests -->
        <section>
            <h2>✨ Hobbies &amp; interests</h2>
            <ul class="hobbies">
                <?php foreach ($hobbies as $icon => $hobby): ?>
                    <li><?= $icon . " " . e($hobby) ?></li>
                <?php endforeach; ?>
            </ul>
        </section>
    </main>

    <!-- Dynamic timestamp -->
    <footer>
        <p>Last updated: <?= $lastUpdated ?></p>
    </footer>

</div>
</body>
</html>
