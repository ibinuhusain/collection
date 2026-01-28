<?php
// test_auth.php
echo "Testing auth.php inclusion...<br>";

// Try including auth.php
$authPath = __DIR__ . '/includes/auth.php';
if (file_exists($authPath)) {
    echo "File exists: $authPath<br>";
    
    // Check for output before session_start
    $content = file_get_contents($authPath);
    $firstLine = explode("\n", $content)[0];
    
    if (trim($firstLine) !== '<?php') {
        echo "ERROR: File has content before PHP tag: " . htmlspecialchars($firstLine) . "<br>";
    }
    
    // Try to include it
    require_once $authPath;
    echo "auth.php included successfully<br>";
    
    // Test functions
    echo "isLoggedIn function exists: " . (function_exists('isLoggedIn') ? 'YES' : 'NO') . "<br>";
    echo "login function exists: " . (function_exists('login') ? 'YES' : 'NO') . "<br>";
} else {
    echo "File NOT found: $authPath<br>";
}
?>