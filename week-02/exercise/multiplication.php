<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Multiplication Table</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; text-align: center; padding: 20px; color: #333; }
        .wrap { overflow-x: auto; }
        table { border-collapse: collapse; margin: 20px auto; }
        th, td { border: 1px solid #ccc; padding: 8px 14px; white-space: nowrap; }
        th { background: #667eea; color: white; }
        tr:nth-child(even) td { background: #f1f3fd; }
    </style>
</head>
<body>
    <h1>Multiplication Table (2 to 9)</h1>
    <div class="wrap">
    <table>
        <tr>
            <?php for ($i = 2; $i <= 9; $i++): ?>
                <th>Table of <?php echo $i; ?></th>
            <?php endfor; ?>
        </tr>
        <?php for ($j = 1; $j <= 10; $j++): ?>
            <tr>
                <?php for ($i = 2; $i <= 9; $i++): ?>
                    <td><?php echo "$i × $j = " . ($i * $j); ?></td>
                <?php endfor; ?>
            </tr>
        <?php endfor; ?>
    </table>
    </div>
</body>
</html>
