<?php
session_start();

function validateSession() {
    // Check if user is logged in
    if (!isset($_SESSION['user_id']) || !isset($_SESSION['browser_locked'])) {
        header("Location: login.php");
        exit;
    }
    
    return true;
}
?>