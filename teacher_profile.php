<?php

include('header.php');
include('db_connect.php');

$teacher_id = $_GET['id'];

$query = "

SELECT
users.name,
teachers.bio,
teachers.hourly_rate,
teachers.profile_image

FROM teachers

JOIN users
ON teachers.teacher_id = users.user_id

WHERE teachers.teacher_id = '$teacher_id'

";

$result = mysqli_query($conn, $query);

$teacher = mysqli_fetch_assoc($result);

?>

<style>

	body{
        background-image: url('img/bg2.png');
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

<div style="text-align: center; margin-left: -0px">

    <h2><?php echo $teacher['name']; ?></h2>

    <img src="img/<?php echo $teacher['profile_image']; ?>" width="300">

    <p><?php echo $teacher['bio']; ?></p>

    <p>$<?php echo $teacher['hourly_rate']; ?>/hour</p>

    <hr>

    <h3>Available Timeslots</h3>

    <?php

    $timeslot_query = "

    SELECT * FROM timeslots

    WHERE teacher_id = '$teacher_id'
    AND is_booked = 0

    ORDER BY start_time ASC

    ";

    $timeslots = mysqli_query($conn, $timeslot_query);

    while ($slot = mysqli_fetch_assoc($timeslots)) {

        echo "<p>";

        echo $slot['start_time'];

        echo " -

    ";

        echo $slot['end_time'];

        echo " ";

        echo "<a href='book_lesson.php?timeslot_id=" .
        $slot['timeslot_id'] .
        "'>Book</a>";

        echo "</p>";
    }

    include('footer.php');

    ?>

</div>