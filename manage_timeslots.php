<?php

include('header.php');
include('db_connect.php');

if ($_SESSION['role'] != 'teacher') {
    die("Access denied.");
}

$teacher_id = $_SESSION['user_id'];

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

<h2>Manage Timeslots</h2>

<form action="save_timeslot.php" method="POST">

    <label>Start Time:</label><br>

    <input type="datetime-local"
           name="start_time"
           required><br><br>

    <label>End Time:</label><br>

    <input type="datetime-local"
           name="end_time"
           required><br><br>

    <input type="submit" value="Add Timeslot">

</form>

<hr>

<div style="text-align: center; margin-left: 0px">    

    <h2>Current Timeslots</h2>

    <?php

    $query = "

    SELECT * FROM timeslots

    WHERE teacher_id = '$teacher_id'

    ORDER BY start_time ASC

    ";

    $result = mysqli_query($conn, $query);

    while ($slot = mysqli_fetch_assoc($result)) {

        echo "<p>";

        echo $slot['start_time'];

        echo " - ";

        echo $slot['end_time'];

        if ($slot['is_booked']) {
            echo " (BOOKED)";
        }

        echo " ";

        echo "<a href='delete_timeslot.php?id=" .
        $slot['timeslot_id'] .
        "'>Delete</a>";

        echo "</p>";
    }

    include('footer.php');

    ?>
</div>