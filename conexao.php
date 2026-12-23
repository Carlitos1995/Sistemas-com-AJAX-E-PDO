<?php 

require_once("config.php");

date_default_timezone_set('Africa/Luanda');


try {
	$pdo = new PDO("mysql:dbname=$base_dados;host=$host","$utilizador","$senha");
} catch (Exception $e) {
	echo "Erro ao conectar a base de dados!".$e;
}

 ?>