<?php

$conn = mysqli_connect("localhost", "root", "", "music_lessons");

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}

?>