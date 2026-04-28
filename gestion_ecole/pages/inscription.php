<?php include("../includes/header.php"); ?>
<div class="container">
<h2>Formulaire d'inscription</h2>
<form action="../traitements/ajouter.php" method="POST" enctype="multipart/form-data">

<label>Nom</label>
<input type="text" name="nom" required>

<label>Post-Nom</label>
<input type="text" name="postnom" required>

<label>Prénom</label>
<input type="text" name="prenom" required>

<label>Nom du père</label>
<input type="text" name="nom_du_pere" required>

<label>Nom de la mère</label>
<input type="text" name="nom_de_la_mere" required>

<label>Sexe</label>
<select name="sexe">
<option value="masculin">masculin</option>
<option value="feminin">feminin</option>
</select>

<label>Date de naissance</label>
<input type="date" name="date_naissance" required>

<label>Lieu de naissance</label>
<input type="text" name="lieu_naissance">

<label>Adresse</label>
<input type="text" name="adresse">

<label>Téléphone</label>
<input type="text" name="telephone">

<label>Email</label>
<input type="email" name="email">

<label>Classe</label>
<input type="text" name="classe">

<label>Matricule</label>
<input type="text" name="matricule">


<label>Photo</label>
<input type="file" name="photo">

<p>
</label><button type="submit">Enregistrer</button>
</p>

</form>
</div>
<?php include("../includes/footer.php"); ?>

