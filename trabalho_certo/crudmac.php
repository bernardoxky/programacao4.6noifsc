<?php
include'../../conectabanco.php';

// Processa o formulário
if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $idmacpav = $_POST["idmacpav"] ?? "";
    $nome = $_POST["nome"] ?? "";
    $ativo = $_POST["ativo"] ?? "";
    if (!empty($idmacpav) && !empty($nome)) {
        $sql = "INSERT INTO macpav (idmacpav, nome, ativo)
                VALUES (:idmacpav, :nome, :ativo)";
        
        $stmt = $conn->prepare($sql);
        $stmt->bindParam(":idmacpav", $idmacpav);
        $stmt->bindParam(":nome", $nome);
        $stmt->bindParam(":ativo", $ativo);
        $stmt->execute();
        // Redireciona para evitar reinclusão com F5
            header("Location: ".$_SERVER['PHP_SELF']."?status=sucesso");
            exit();        
    } else {
        echo "<p>Preencha todos os campos.</p>";
    }
}
?>
<html>
    <link rel="stylesheet" href="style.css">
    <div class="container">        
        <!-- Formulário -->
        <form method="post" action="">
            <label>IdMAC:</label>
            <input type="text" name="idmacpav" required><br><br>

            <label>Nome:</label>
            <input type="text" name="nome" required><br><br>
            
            <label>Ativo:</label>
            <input type="checkbox" id="ativo" name="ativo" value="1"><br><br>

            <button type='submit'>Atualizar</button>
        </form>
    </div>
<div class="container">
<h3>Placas MAC</h3>
<table border="1">
<tr>
</tr>

<?php

// DELETE
if (isset($_GET["delete"])) {
    $idmacpav = $_GET["delete"];
    $sql = "DELETE FROM macpav WHERE idmacpav = :idmacpav";
    $stmt = $conn->prepare($sql);
    $stmt->bindParam(":idmacpav", $idmacpav);
    $stmt->execute();
}

// UPDATE
if ($_SERVER["REQUEST_METHOD"] === "POST" && isset($_POST["acao"]) &&
$_POST["acao"] === "update") {
    $idmacpav = $_POST["idmacpav"];
    $novoNome = $_POST["novoNome"];
    $novoAtivo = $_POST["novoAtivo"];

    $sql = "UPDATE macpav SET nome=:novoNome, ativo=:novoAtivo WHERE idmacpav = :idmacpav";
    $stmt = $conn->prepare($sql);
    $stmt->bindParam(":idmacpav", $idmacpav);
    $stmt->bindParam(":novoNome", $novoNome);
    $stmt->bindParam(":novoAtivo", $novoAtivo);
    $stmt->execute();
}
$sql = 'SELECT idmacpav, nome, ativo FROM macpav';
$resultado = $conn->query($sql);
foreach ($resultado as $row) {
    echo "<tr>";

    echo "<td>
            <!-- Formulário UPDATE -->
            <form method='post' action='' style='display:inline;'>
                <input type='hidden' name='acao' value='update'>
                <input type='hidden' name='idmacpav' value='$row[0]'>
                <label>Nome:<input type='text' name='novoNome' value='$row[1]'>
                <label>Ativo:<input type='text' name='novoAtivo' value='$row[2]'>
                <button type='submit'>Atualizar</button>
            </form>
            <!-- Link DELETE -->
            <a  href='?delete=$row[0]' onclick=\"return confirm('Deseja excluir?')\">Excluir</a>
          </td>
          </tr></div>";
}
?>  
</table>
</html>
