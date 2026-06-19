<?php

include('header.php');
include('db_connect.php');

if ($_SESSION['role'] != 'admin') {
    die("Access denied.");
}

?>

<style>

	body{
        background-image: url('img/bg1.png');
        background-repeat: no-repeat;
        background-color:#000000;
        background-size: cover;
    }

    a {
        font-size: 2.5rem;
        text-align: center;
        color: #c30000;
    }
</style>

<h2>Manage Users</h2>

<div style="text-align: center; margin-left: 0px">

    <?php

    $query = "

    SELECT *
    FROM users

    WHERE role = 'customer'

    ORDER BY created_at DESC

    ";

    $result = mysqli_query($conn, $query);

    while ($user = mysqli_fetch_assoc($result)) {

        echo "<p>";

        echo $user['name'];

        echo " | ";

        echo $user['email'];

        echo " | ";

        echo $user['created_at'];

        echo " ";

        echo "<a href='delete_user.php?id=" .
        $user['user_id'] .
        "'>Delete</a>";

        echo "</p>";
    }

    include('footer.php');

    ?>
</div>