<?php
include("../config/config.php");
include("../includes/header.php");

// Vérification si on reçoit un ID via GET
$id = isset($_GET['id']) ? (int) $_GET['id'] : 0;

// Si le formulaire est soumis
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $id      = isset($_POST['id']) ? (int) $_POST['id'] : 0;
    $nom     = trim($_POST['nom']);
    $postnom = trim($_POST['postnom']);
    $prenom  = trim($_POST['prenom']);
    $classe  = trim($_POST['classe']);

    if ($id > 0) {
        $stmt = $conn->prepare("UPDATE eleves SET nom = ?, postnom = ?, prenom = ?, classe = ? WHERE id = ?");
        $stmt->bind_param("ssssi", $nom, $postnom, $prenom, $classe, $id);

        if ($stmt->execute()) {
            echo "<p style='color:green;'>Élève modifié avec succès.</p>";
            // Redirection possible vers la liste
            // header("Location: liste_eleves.php?success=1");
            // exit;
        } else {
            echo "<p style='color:red;'>Erreur lors de la modification : " . htmlspecialchars($stmt->error) . "</p>";
        }
        $stmt->close();
    } else {
        echo "<p style='color:red;'>ID invalide.</p>";
    }
}

// Récupération des données de l’élève pour affichage du formulaire
if ($id > 0) {
    $stmt = $conn->prepare("SELECT * FROM eleves WHERE id = ?");
    $stmt->bind_param("i", $id);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();
    $stmt->close();
}
?>

<div class="container">
    <h2>Modifier un élève</h2>

    <?php if (!empty($row)) : ?>
        <form action="" method="POST">
            <input type="hidden" name="id" value="<?php echo htmlspecialchars($row['id']); ?>">

            <label>Nom</label>
            <input type="text" name="nom" value="<?php echo htmlspecialchars($row['nom']); ?>" required>

            <label>Post_nom</label>
            <input type="text" name="postnom" value="<?php echo htmlspecialchars($row['postnom']); ?>" required>

            <label>Prénom</label>
            <input type="text" name="prenom" value="<?php echo htmlspecialchars($row['prenom']); ?>" required>

            <label>Classe</label>
            <input type="text" name="classe" value="<?php echo htmlspecialchars($row['classe']); ?>" required>

            <button type="submit">Modifier</button>
        </form>
    <?php else : ?>
        <p style="color:red;">Élève introuvable.</p>
    <?php endif; ?>
</div>

<?php
include("../includes/footer.php");
$conn->close();
?>
