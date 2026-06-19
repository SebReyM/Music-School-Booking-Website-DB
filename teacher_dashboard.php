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

<h2>Welcome,
<?php echo $_SESSION['name']; ?>!</h2>

<ul>

<div style="text-align: center; margin-left: -45px">
    <p>
    <a href="manage_timeslots.php">
    Manage Timeslots
    </a>
    </p>

    <p>
    <a href="edit_profile.php">
    Edit Profile
    </a>
    </p>

    <p>
    <a href="view_students.php">
    View Students
    </a>
    </p>
</div>

</ul>

<h3>Upcoming Lessons</h3>

<?php

$query = "

SELECT
timeslots.start_time,
timeslots.end_time,
users.name AS student_name

FROM bookings

JOIN timeslots
ON bookings.timeslot_id = timeslots.timeslot_id

JOIN users
ON bookings.customer_id = users.user_id

WHERE timeslots.teacher_id = '$teacher_id'

ORDER BY timeslots.start_time ASC

";

$result = mysqli_query($conn, $query);

while ($lesson = mysqli_fetch_assoc($result)) {

    echo "<p>";

    echo $lesson['student_name'];

    echo " | ";

    echo $lesson['start_time'];

    echo " - ";

    echo $lesson['end_time'];

    echo "</p>";
}

include('footer.php');

?>