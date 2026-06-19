<?php

include('header.php');
include('db_connect.php');

if ($_SESSION['role'] != 'teacher') {
    die("Access denied.");
}

$teacher_id = $_SESSION['user_id'];

$query = "

SELECT * FROM teachers

WHERE teacher_id = '$teacher_id'

";

$result = mysqli_query($conn, $query);

$teacher = mysqli_fetch_assoc($result);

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

<h2>Edit Teacher Profile</h2>

<div style="text-align: center; margin-left: 0px">

    <form action="update_profile.php" method="POST">

        <label>Bio:</label><br>

        <textarea name="bio"
                rows="10"
                cols="50"><?php
                echo $teacher['bio'];
                ?></textarea><br><br>

        <label>Hourly Rate:</label><br>

        <input type="number"
            step="0.01"
            name="hourly_rate"
            value="<?php echo $teacher['hourly_rate']; ?>">
            <br><br>

        <label>Profile Image Filename:</label><br>

        <input type="text"
            name="profile_image"
            value="<?php echo $teacher['profile_image']; ?>">
            <br><br>

        <input type="submit" value="Update Profile">

    </form>

    <?php
    include('footer.php');
    ?>
</div>