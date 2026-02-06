<?php
$con =mysqli_connect('localhost','root','');
if(!$con) { 
	die("Cannot connect." . mysqli_error());
}
mysqli_select_db($con,'orphanage') or die("Cannot select database". mysqli_error());

?>
