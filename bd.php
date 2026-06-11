<?php

$servidor="localhost";
$baseDatos="hrms_enterprise";
$usuario="root";
$password="";

try{

$conexion = new PDO(
"mysql:host=$servidor;dbname=$baseDatos;charset=utf8",
$usuario,
$password
);

$conexion->setAttribute(
PDO::ATTR_ERRMODE,
PDO::ERRMODE_EXCEPTION
);

}catch(Exception $e){

echo $e->getMessage();

}

?>