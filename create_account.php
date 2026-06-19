<?php

include('db_connect.php');

$name = $_POST['name'];
$email = $_POST['email'];
$password = $_POST['password'];

$query = "INSERT INTO users
(name, email, password_hash, role, created_at)

VALUES

('$name', '$email', '$password', 'customer', NOW())";

if (mysqli_query($conn, $query)) {

    echo "Account created successfully! Redirecting to login...";

    echo "<script>
            setTimeout(function() {
                window.location.href = 'login.php';
            }, 3000);
          </script>";

} else {

    echo "Error creating account.";

}

?>