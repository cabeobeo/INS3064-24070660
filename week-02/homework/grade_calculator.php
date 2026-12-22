<?php
// ===== Student data: associative arrays holding indexed score arrays =====
$students = [
    ['name' => 'Alice Nguyen', 'scores' => [85, 92, 78, 90]],
    ['name' => 'Bob Tran',     'scores' => [70, 65, 80, 72]],
    ['name' => 'Chi Le',       'scores' => [100, 100, 100, 100]], // Perfect scores
    ['name' => 'Dung Pham',    'scores' => [75, 75, 75, 75]],     // Identical scores
    ['name' => 'Emi Hoang',    'scores' => [0, 55, 62, 48]],      // Includes a zero
    ['name' => 'Giang Vu',     'scores' => [88, 92, 90, 90]],     // Exactly 90
    ['name' => 'Khanh Do',     'scores' => [62, 68, 60, 66]],
];

// Add up the scores with a for loop, then divide by how many there are
function calculateAverage(array $scores): float
{
    $count = count($scores);
    if ($count === 0) {
        return 0.0; // Avoid division by zero
    }

    $total = 0;
    for ($i = 0; $i < $count; $i++) {
        $total += $scores[$i];
    }

    return round($total / $count, 1);
}

// Turn an average into a letter grade
function assignGrade(float $average): string
{
    if ($average >= 90) {
        return 'A';
    } elseif ($average >= 80) {
        return 'B';
    } elseif ($average >= 70) {
        return 'C';
    } elseif ($average >= 60) {
        return 'D';
    } else {
        return 'F';
    }
}

// ===== Build the results =====
$results = [];
foreach ($students as $student) {
    $scores  = $student['scores'];
    $average = calculateAverage($scores);

    $results[] = [
        'name'    => $student['name'],
        'scores'  => implode(', ', $scores),
        'average' => $average,
        'highest' => max($scores),
        'lowest'  => min($scores),
        'grade'   => assignGrade($average),
    ];
}

// Sort by average, highest first
usort($results, function (array $a, array $b): int {
    return $b['average'] <=> $a['average'];
});
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Grade Calculator</title>
    <style>
        body { margin: 0; padding: 32px 16px; background: #eef2f7; color: #1c2b3a;
               font: 16px/1.5 "Segoe UI", Verdana, sans-serif; }
        main { max-width: 860px; margin: 0 auto; }
        h1 { margin: 0; color: #1f3a68; }
        .table-wrap { overflow-x: auto; background: #fff; border-radius: 10px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; border-bottom: 1px solid #d8e0ea; text-align: center; }
        th { background: #1f3a68; color: #fff; }
        th.name, td.name { text-align: left; }
        tbody tr:nth-child(even) { background: #f5f8fc; }
        .grade { display: inline-block; width: 32px; border-radius: 6px; color: #fff; font-weight: bold; }
        .grade-a { background: #1b7f3b; }
        .grade-b { background: #1d65c1; }
        .grade-c { background: #8a6500; }
        .grade-d { background: #b84a00; }
        .grade-f { background: #c0262c; }
    </style>
</head>
<body>
<main>
    <h1>Student Grade Calculator</h1>
    <p>Prepared by Nguyễn Thị Thanh Hà (24070660)</p>

    <div class="table-wrap">
        <table>
            <thead>
                <tr>
                    <th>Rank</th>
                    <th class="name">Name</th>
                    <th>Scores</th>
                    <th>Average</th>
                    <th>Highest</th>
                    <th>Lowest</th>
                    <th>Grade</th>
                </tr>
            </thead>
            <tbody>
                <?php for ($i = 0; $i < count($results); $i++): ?>
                    <?php $row = $results[$i]; ?>
                    <tr>
                        <td><?= $i + 1 ?></td>
                        <td class="name"><?= htmlspecialchars($row['name']) ?></td>
                        <td><?= $row['scores'] ?></td>
                        <td><?= number_format($row['average'], 1) ?></td>
                        <td><?= $row['highest'] ?></td>
                        <td><?= $row['lowest'] ?></td>
                        <td><span class="grade grade-<?= strtolower($row['grade']) ?>"><?= $row['grade'] ?></span></td>
                    </tr>
                <?php endfor; ?>
            </tbody>
        </table>
    </div>
</main>
</body>
</html>
