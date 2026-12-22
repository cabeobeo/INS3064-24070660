<?php
// Exercise 2: Personal Profile Page
$fullName  = "John Doe";
$studentId = "123456789";
$class     = "INS3064-01";
$email     = "johndoe@email.com";
date_default_timezone_set("Asia/Ho_Chi_Minh");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - <?php echo $fullName; ?></title>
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
        .avatar { width: 100px; height: 100px; background: linear-gradient(135deg, #667eea, #764ba2); border-radius: 50%; margin: 0 auto 20px; display: flex; align-items: center; justify-content: center; font-size: 40px; color: white; }
        .datetime { margin-top: 20px; padding: 15px; background: #f8f9fa; border-radius: 8px; font-size: 14px; color: #666; }
        img.avatar {
    display: block;
    width: 120px;
    height: 120px;
    margin: 0 auto 12px;
    border-radius: 50%;
    object-fit: cover;
}
    </style>
</head>
<body>
    <div class="card">
        <img class="avatar" src="photo.png" alt="Profile photo">
        <h1><?php echo $fullName; ?></h1>
        <p class="subtitle">Student <?php echo $class; ?></p>
        <div class="info">
            <div class="info-item"><span class="label">📋 Student ID:</span><span class="value"><?php echo $studentId; ?></span></div>
            <div class="info-item"><span class="label">📚 Class:</span><span class="value"><?php echo $class; ?></span></div>
            <div class="info-item"><span class="label">📧 Email:</span><span class="value"><?php echo $email; ?></span></div>
        </div>
    </div>
</body>
</html>
