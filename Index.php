<?php
include('inc/conexao.php');
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Consulta de Dados</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            color: #333;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
            margin-bottom: 20px;
        }
        th, td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: left;
        }
        th {
            background-color: #f4f4f4;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
    </style>
</head>
<body>

    <?php
  
    echo "<h2>Alunos</h2>";
    $sql = "SELECT * FROM alunos";
    $resultado = $conexao->query($sql);

    if ($resultado && $resultado->num_rows > 0) {
        echo "<table>";
        echo "<tr><th>RM</th><th>Nome</th><th>E-mail</th></tr>";
        while ($aluno = $resultado->fetch_assoc()) {
            echo "<tr>";
            echo "<td>" . $aluno['ds_matricula'] . "</td>";
            echo "<td>" . $aluno['nm_aluno'] . "</td>";
            echo "<td>" . $aluno['ds_email'] . "</td>";
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "<p>Nenhum aluno encontrado.</p>";
    }

   
    echo "<hr><h2>Professores</h2>";
    $sql = "SELECT * FROM professores";
    $resultado = $conexao->query($sql);

    if ($resultado && $resultado->num_rows > 0) {
        echo "<table>";
        echo "<tr><th>Código</th><th>Nome</th><th>E-mail</th></tr>";
        while ($prof = $resultado->fetch_assoc()) {
            echo "<tr>";
            echo "<td>" . $prof['cd_professor'] . "</td>";
            echo "<td>" . $prof['nm_professor'] . "</td>";
            echo "<td>" . $prof['ds_email'] . "</td>";
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "<p>Nenhum professor encontrado.</p>";
    }

  
    echo "<hr><h2>Disciplinas</h2>";
    $sql = "SELECT * FROM disciplinas";
    $resultado = $conexao->query($sql);

    if ($resultado && $resultado->num_rows > 0) {
        echo "<table>";
        echo "<tr><th>Código</th><th>Nome da Disciplina</th><th>Carga Horária</th></tr>";
        while ($disc = $resultado->fetch_assoc()) {
            echo "<tr>";
            echo "<td>" . $disc['cd_disciplina'] . "</td>";
            echo "<td>" . $disc['nm_disciplina'] . "</td>";
            echo "<td>" . $disc['ds_carga_horaria'] . "h</td>";
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "<p>Nenhuma disciplina encontrada.</p>";
    }

  
    echo "<hr><h2>Professor x Disciplina (Tabela-solução)</h2>";
    $sql = "SELECT 
                p.nm_professor,
                d.nm_disciplina,
                d.ds_carga_horaria
            FROM professor_disciplina pd
            INNER JOIN professores p ON pd.cd_professor = p.cd_professor
            INNER JOIN disciplinas d ON pd.cd_disciplina = d.cd_disciplina
            ORDER BY p.nm_professor";

    $resultado = $conexao->query($sql);

    if ($resultado && $resultado->num_rows > 0) {
        echo "<table>";
        echo "<tr><th>Professor</th><th>Disciplina</th><th>Carga Horária</th></tr>";
        while ($row = $resultado->fetch_assoc()) {
            echo "<tr>";
            echo "<td>" . $row['nm_professor'] . "</td>";
            echo "<td>" . $row['nm_disciplina'] . "</td>";
            echo "<td>" . $row['ds_carga_horaria'] . "h</td>";
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "<p>Nenhum relacionamento encontrado.</p>";
    }
    ?>

</body>
</html>