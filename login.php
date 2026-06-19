<?php
include('header.php');
?>

<style>

	body{
        background-image: url('img/signin.png');
        background-repeat: no-repeat;
        background-color:#000000;
        background-size: cover;
    }
</style>

<h2>Login</h2>

<div style="text-align: center; margin-top: 17rem; margin-left: 55rem; margin-right: 55rem;">
    <form action="authenticate.php" method="POST">

        <label>Email:</label><br>
        <input type="email" name="email" required><br><br>

        <label>Password:</label><br>
        <input type="password" name="password" required><br><br>

        <input type="submit" value="Login">

    </form>
</div>

<?php
include('footer.php');
?>