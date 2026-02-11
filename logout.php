<?php
session_start();

// Destroy session completely
session_unset();
session_destroy();

// Redirect to login
header("Location: ../login.php"); 
exit();
?>