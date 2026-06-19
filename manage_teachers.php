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

<h2>Manage Teachers</h2>

<div style="text-align: center; margin-left: 0px">


    <h3>Create Teacher Account</h3>

    <form action="create_teacher.php" method="POST">

        <label>Name:</label><br>
        <input type="text" name="name" required><br><br>

        <label>Email:</label><br>
        <input type="email" name="email" required><br><br>

        <label>Password:</label><br>
        <input type="password" name="password" required><br><br>

        <label>Bio:</label><br>
        <textarea name="bio"></textarea><br><br>

        <label>Hourly Rate:</label><br>
        <input type="number"
            step="0.01"
            name="hourly_rate"><br><br>

        <label>Profile Image Filename:</label><br>
        <input type="text"
            name="profile_image"><br><br>

        <input type="submit" value="Create Teacher">

    </form>

    <hr>

    <h3>Current Teachers</h3>

    <?php

    $query = "

    SELECT
    teachers.teacher_id,
    users.name,
    users.email,
    teachers.hourly_rate

    FROM teachers

    JOIN users
    ON teachers.teacher_id = users.user_id

    ";

    $result = mysqli_query($conn, $query);

    while ($teacher = mysqli_fetch_assoc($result)) {

        echo "<p>";

        echo $teacher['name'];

        echo " | ";

        echo $teacher['email'];

        echo " | $";

        echo $teacher['hourly_rate'];

        echo " ";

        echo "<a href='delete_teacher.php?id=" .
        $teacher['teacher_id'] .
        "'>Delete</a>";

        echo "</p>";
    }

    include('footer.php');

    ?>
</div>