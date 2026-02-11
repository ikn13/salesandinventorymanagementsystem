<?php 
session_start();
require('connect.php');

// Initialize message variables
$message = "";
$message_type = "";

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $login_id = trim($_POST['login_id']);
    $password = trim($_POST['password']);

    // Query: check user by username or email
    $sql = "SELECT * FROM tblusers 
            WHERE (username = ? OR email = ?) 
            AND password = ? 
            LIMIT 1";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("sss", $login_id, $login_id, $password);
    $stmt->execute();
    $result = $stmt->get_result();

    if ($result && $result->num_rows > 0) {
        $user = $result->fetch_assoc();
        
        // Store session data
        $_SESSION['user_id'] = $user['user_id'];
        $_SESSION['username'] = $user['username'];
        $_SESSION['role'] = $user['role'];
        $_SESSION['branch_id'] = $user['branch_id'];
        $_SESSION['browser_locked'] = true; // Mark browser as locked

        // Redirect by role - UPDATED FOR VARCHAR ROLES
        $role = $user['role'];
        
        // For Admin (exact match)
        if ($role == 'Admin') {
            header("Location: admin/admin_dashboard.php");
            exit;
        } 
        // For any Cashier (Cashier 1, Cashier 2, etc.)
        elseif (strpos($role, 'Cashier') !== false) {
            header("Location: cashier/cashier_dashboard.php");
            exit;
        } 
        // For Employee (if you still use this)
        elseif ($role == 'Employee') {
            header("Location: employee/employee_dashboard.php");
            exit;
        } 
        else {
            $message = "Unknown role! Role found: " . htmlspecialchars($role);
            $message_type = "danger";
        }
    } else {
        $message = "Invalid username/email or password!";
        $message_type = "danger";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Garcia's Gasul</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow-lg">
                <div class="card-header text-white text-center" style="background-color: #003869;">
                    <h4>Login</h4>
                </div>
                <div class="card-body">
                    <?php if ($message): ?>
                        <div class="alert alert-<?= $message_type ?>"><?= $message ?></div>
                    <?php endif; ?>
                    <form method="POST">
                        <div class="mb-3">
                            <label>Username or Email</label>
                            <input type="text" name="login_id" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label>Password</label>
                            <input type="password" name="password" class="form-control" required>
                        </div>
                        <button type="submit" class="btn w-100" style="background-color: #003869; color:white;">Login</button>
                    </form>
                    <div class="text-center mt-3">
                        <a href="register.php" class="text-decoration-none">Need an account? Register here</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>