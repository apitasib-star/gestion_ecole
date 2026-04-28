<?php
include("../config/config.php");
$nom= $_POST["nom"];
$postnom=$_POST["postnom"];
$prenom=$_POST["prenom"];
$nom_du_pere=$_POST["nom_du_pere"];
$nom_de_la_mere=$_POST["nom_de_la_mere"];
$sexe=$_POST["sexe"];
$date_naissance=$_POST["date_naissance"];
$lieu_naissance=$_POST["lieu_naissance"];
$adresse=$_POST["adresse"];
$telephone=$_POST["telephone"];
$email=$_POST["email"];
$classe=$_POST["classe"];
$matricule=$_POST["matricule"];
$photo=$_FILES["photo"]["name"];
$tmp=$_FILES["photo"]["tmp_name"];

move_uploaded_file($tmp, "../uploads/".$photo);
$sql="INSERT INTO
eleves(nom, postnom, prenom, nom_du_pere, nom_de_la_mere, sexe, date_naissance, lieu_naissance, adresse, telephone, email, classe, matricule, photo)
VALUES('$nom','$postnom','$prenom','$nom_du_pere','$nom_de_la_mere','$sexe','$date_naissance','$lieu_naissance','$adresse',
	'$telephone','$email','$classe', '$matricule','$photo')";

$conn->query($sql); 

header("Location: ../pages/liste.php");
?>