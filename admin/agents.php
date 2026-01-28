<?php
// ... [Your existing PHP code remains exactly the same] ...
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agents - Apparels Collection</title>
    <link rel="stylesheet" href="../css/modern-dashboard.css">
    <link rel="stylesheet" href="../css/agents.css">
    <link rel="manifest" href="../manifest.json">
    <link rel="icon" type="image/png" href="/images/icon-192x192.png">
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet" />
    <script src="../js/app.js" defer></script>
</head>
<body>
    <div class="container">
        <!-- Sidebar Navigation -->
        <div class="sidebar">
            <div class="sidebar-header">
        <div class="sidebar-logo" align="center">
             <img src="../images/logo.png" alt="Apparel Collection Logo" width="auto" height="80px" object-fit: "contain" loading="lazy">
            <div class="sidebar-logo-text"></div>
        </div>
    </div>
            
            <div class="sidebar-nav">
                <a href="dashboard.php" class="nav-item">
                    <span class="material-symbols-outlined">home</span>
                    <span>Dashboard</span>
                </a>
                <a href="assignments.php" class="nav-item">
                    <span class="material-symbols-outlined">assignment</span>
                    <span>Assignments</span>
                </a>
                <a href="agents.php" class="nav-item active">
                    <span class="material-symbols-outlined">people</span>
                    <span>Agents</span>
                </a>
                <a href="management.php" class="nav-item">
                    <span class="material-symbols-outlined">settings</span>
                    <span>Management</span>
                </a>
                <a href="store_data.php" class="nav-item">
                    <span class="material-symbols-outlined">storefront</span>
                    <span>Store Data</span>
                </a>
                <a href="bank_approvals.php" class="nav-item">
                    <span class="material-symbols-outlined">receipt_long</span>
                    <span>Bank Approvals</span>
                </a>
            </div>
        </div>
        
        <!-- Overlay for mobile sidebar -->
        <div class="overlay"></div>
        
        <!-- Main Content Area -->
        <div class="main-content">
            <!-- Top Header -->
            <div class="top-header">
                <div class="header-left">
                    <div class="hamburger">
                        <span></span>
                        <span></span>
                        <span></span>
                    </div>
                    <div class="header-title">Agents</div>
                </div>
                <div class="header-right">
                    <a href="../logout.php" class="logout-btn">
                        <span class="material-symbols-outlined">logout</span>
                        Logout
                    </a>
                </div>
            </div>
            
            <!-- Page Content -->
            <div class="content">
                <?php if (isset($success_message)): ?>
                    <div class="alert alert-success">
                        <span class="material-symbols-outlined">check_circle</span>
                        <?php echo htmlspecialchars($success_message); ?>
                    </div>
                <?php endif; ?>
                
                <?php if (isset($error_message)): ?>
                    <div class="alert alert-danger">
                        <span class="material-symbols-outlined">error</span>
                        <?php echo htmlspecialchars($error_message); ?>
                    </div>
                <?php endif; ?>
                
                <h2>
                    <span class="material-symbols-outlined">upload</span>
                    Import Agents via Excel
                </h2>
                
                <form method="post" action="" enctype="multipart/form-data">
                    <input type="hidden" name="import_agents" value="1">
                    
                    <div class="form-group">
                        <label for="excel_file">Upload Excel File:</label>
                        <input type="file" id="excel_file" name="excel_file" accept=".xlsx,.xls,.csv" required>
                        <small>Excel file should have columns: Agent_Name, Username, Userid, Phone, Password (optional - default will be used if blank)</small>
                    </div>
                    
                    <button type="submit" class="btn">
                        <span class="material-symbols-outlined">file_upload</span>
                        Import from Excel
                    </button>
                </form>
                
                <h2 style="margin-top: 40px;">
                    <span class="material-symbols-outlined">group</span>
                    All Agents
                </h2>
                
                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>Agent Name</th>
                                <th>User ID</th>
                                <th>Username</th>
                                <th>Phone</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($agents as $agent): ?>
                                <tr>
                                    <td><?php echo htmlspecialchars($agent['name']); ?></td>
                                    <td><?php echo htmlspecialchars($agent['id']); ?></td>
                                    <td><?php echo htmlspecialchars($agent['username']); ?></td>
                                    <td><?php echo htmlspecialchars($agent['phone']); ?></td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script>
    document.addEventListener('DOMContentLoaded', function() {
        console.log('DOM fully loaded - testing hamburger');
        
        // Get elements
        const hamburger = document.querySelector('.hamburger');
        const sidebar = document.querySelector('.sidebar');
        const overlay = document.querySelector('.overlay');
        
        // Debug: Log elements to confirm they're found
        console.log('Hamburger:', hamburger);
        console.log('Sidebar:', sidebar);
        console.log('Overlay:', overlay);
        
        // Add basic click handler
        hamburger.addEventListener('click', function(e) {
            e.stopPropagation();
            
            // Toggle classes
            sidebar.classList.toggle('active');
            overlay.classList.toggle('active');
            document.body.classList.toggle('menu-open');
        });
        
        // Close menu when clicking overlay
        overlay.addEventListener('click', function() {
            sidebar.classList.remove('active');
            overlay.classList.remove('active');
            document.body.classList.remove('menu-open');
        });
        
        // Close menu when clicking outside on mobile
        document.addEventListener('click', function(e) {
            if (window.innerWidth <= 992 && 
                !sidebar.contains(e.target) && 
                !hamburger.contains(e.target)) {
                console.log('Clicked outside - closing menu');
                sidebar.classList.remove('active');
                overlay.classList.remove('active');
                document.body.classList.remove('menu-open');
            }
        });
    });
</script>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const hamburger = document.querySelector('.hamburger');
        
        // Test click with alert
        hamburger.addEventListener('click', function() {
            alert('Hamburger clicked!');
            console.log('Hamburger clicked!');
        });
        
        // Test with direct style change
        hamburger.addEventListener('mousedown', function() {
            this.style.backgroundColor = 'red';
        });
        
        hamburger.addEventListener('mouseup', function() {
            this.style.backgroundColor = 'transparent';
        });
    });
</script>
</body>
</html>