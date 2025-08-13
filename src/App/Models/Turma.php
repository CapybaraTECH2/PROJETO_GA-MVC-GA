<?php

namespace App\Models;

use App\Models\BD;  
 
class Turma
{
    public function getInfo()
    {
        $conn = BD::connect();
        $stmt = $conn->prepare("SELECT t.*, c.nome as curso_nome, d.nome as disciplina_nome, d.carga_horaria_semanal, d.sigla g.ano as grade_nome,
        (SELECT GROUP_CONCAT(p.nome SEPARATOR ', ') FROM professores_has_turmas AS pt JOIN professores AS p ON p.id = pt.professores_id WHERE pt.turmas_id = t.id) AS professores_nome 
        FROM turmas as t 
        JOIN cursos as c on t.cursos_id = c.id  
        JOIN disciplina AS d ON d.id = t.disciplina_id 
        JOIN grades as g ON d.grade_id = g.id
        ORDER BY t.semestre, t.periodo, d.nome ASC");
        $stmt->execute();
        return $stmt->fetchAll();
    }

    public function getAll()
    {
        $conn = BD::connect();
        $stmt = $conn->prepare("SELECT t. *, d.nome as disciplina_nome, c.nome as cursos_nome FROM turmas AS t JOIN disciplina AS d JOIN cursos as c ON t.disciplina_id = d.id and t.cursos_id = c.id");
        $stmt->execute();
        return $stmt->fetchAll();
    }

    public function findById($id)
    {
        $conn = BD::connect();
        $stmt = $conn->prepare("SELECT * FROM turmas WHERE id = :id");
        $stmt->bindParam(':id', $id);
        $stmt->execute();
        return $stmt->fetch();
    }

     public function save($codigo_turma, $periodo, $semestre, $sigla, $sala, $dias_aulas, $professor, $disciplina, $cursos_id){

        $conn = BD::connect();
 
        $stmt = $conn->prepare("INSERT INTO turmas (codigo_turma, periodo, semestre, sigla, sala, dias_aulas, cursos_id, professor, disciplina) VALUES (:codigo_turma, :periodo, :semestre, :sigla, :sala, :dias_aulas, :cursos_id, :professor, :disciplina)");
        $stmt->bindParam(':codigo_turma', $codigo_turma);
        $stmt->bindParam(':periodo', $periodo);
        $stmt->bindParam(':semestre', $semestre);
        $stmt->bindParam(':sigla', $sigla);
        $stmt->bindParam(':sala', $sala);
        $stmt->bindParam('cursos_id', $cursos_id);
        $stmt->bindParam(':professor', $professor);
        $stmt->bindParam(':disciplina', $disciplina);
        $stmt->bindParam(':dias_aulas', $dias_aulas);
        $stmt->execute();

        return $conn->lastInsertId();

    }


     public function update($codigo_turma, $periodo, $semestre, $sigla, $sala, $dias_aulas, )
     {
         $conn = BD::connect();
        
         $turma = $this->findById($id);

         if (!$turma) {
             die("Turma não encontrada.");
         }

         $stmt = $conn->prepare("INSERT INTO turmas (:codigo_turma, :periodo, :semestre, :sigla, :sala, :dias_aulas,  WHERE id = :id");
        $stmt->bindParam(':codigo_turma', $codigo_turma);
        $stmt->bindParam(':periodo', $periodo);
        $stmt->bindParam(':semestre', $semestre);
        $stmt->bindParam(':sigla', $sigla);
        $stmt->bindParam(':sala', $sala);
        $stmt->bindParam(':dias_aulas', $dias_aulas);
        $stmt->execute();
     }

    public function delete($id)
    {
        $conn = BD::connect();

        $turma = $this->findById($id);
        if (!$turma) {
            die("Usuário não encontrado.");
    }
    
     
        $sql = $conn->prepare(query: "DELETE FROM turmas WHERE id = :id");
        $sql->bindValue(param: ":id", value: $turma->id);
        $sql->execute();


        return true;
    }

}