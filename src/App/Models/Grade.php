<?php

namespace App\Models;
use App\Models\BD;
 
class Grade
{
    public function getAll()
    {
        $conn = BD::connect();
        $stmt = $conn->prepare("SELECT g.*, c.nome as curso_nome, c.unidade as curso_unidade FROM grades as g JOIN cursos as c ON g.cursos_id = c.id");
        $stmt->execute();
        return $stmt->fetchAll();
    }

    public function findById($id)
    {
        $conn = BD::connect();
        $stmt = $conn->prepare("SELECT * FROM grades WHERE id = :id");
        $stmt->bindParam(':id', $id);
        $stmt->execute();
        return $stmt->fetch();
    }

    public function save($ano, $modalidade, $periodicidade_ingresso, $turno, $ch_presencial, $ch_distancia, $duracao_aula, $duracao_minima, $duracao_maxima, $vagas_ofertadas, $cursos_id){

        $conn = BD::connect();
  
        $stmt = $conn->prepare("INSERT INTO grades (ano, modalidade,  periodicidade_ingresso, turno, ch_presencial, ch_distancia, duracao_aula, duracao_minima, duracao_maxima, vagas_ofertadas, cursos_id) VALUES (:ano, :modalidade,  :periodicidade_ingresso, :turno, :ch_presencial, :ch_distancia, :duracao_aula, :duracao_minima, :duracao_maxima, :vagas_ofertadas, :cursos_id)");
        $stmt->bindParam(':ano', $ano);
        $stmt->bindParam(':modalidade', $modalidade);
        $stmt->bindParam(':periodicidade_ingresso', $periodicidade_ingresso);
        $stmt->bindParam(':turno', $turno);
        $stmt->bindParam(':ch_presencial', $ch_presencial);
        $stmt->bindParam(':ch_distancia', $ch_distancia);
        $stmt->bindParam(':duracao_aula', $duracao_aula);
        $stmt->bindParam(':duracao_minima', $duracao_minima);
        $stmt->bindParam(':duracao_maxima', $duracao_maxima);
        $stmt->bindParam(':vagas_ofertadas', $vagas_ofertadas);
        $stmt->bindParam(':cursos_id', $cursos_id);
        $stmt->execute();

        return $conn->lastInsertId();
    }

    public function update($id, $ano, $modalidade, $periodicidade_ingresso, $turno, $ch_presencial, $ch_distancia, $duracao_aula, $duracao_minima, $duracao_maxima, $vagas_ofertadas, $cursos_id)
     {
         $conn = BD::connect();
        
         $grade = $this->findById($id);

         if (!$grade) {
             die("Grade não encontrado.");
         }

        
         $stmt = $conn->prepare("UPDATE grades SET ano = :ano, modalidade = :modalidade, periodicidade_ingresso = :periodicidade_ingresso, turno = :turno, ch_presencial = :ch_presencial, ch_distancia = :ch_distancia, duracao_aula = :duracao_aula, duracao_minima = :duracao_minima, duracao_maxima = :duracao_maxima, vagas_ofertadas = :vagas_ofertadas, cursos_id = :cursos_id WHERE id = :id");
        $stmt->bindParam(':id', $id);
        $stmt->bindParam(':ano', $ano);
        $stmt->bindParam(':modalidade', $modalidade);
        $stmt->bindParam(':periodicidade_ingresso', $periodicidade_ingresso);
        $stmt->bindParam(':turno', $turno);
        $stmt->bindParam(':ch_presencial', $ch_presencial);
        $stmt->bindParam(':ch_distancia', $ch_distancia);
        $stmt->bindParam(':duracao_aula', $duracao_aula);
        $stmt->bindParam(':duracao_minima', $duracao_minima);
        $stmt->bindParam(':duracao_maxima', $duracao_maxima);
        $stmt->bindParam(':vagas_ofertadas', $vagas_ofertadas);
        $stmt->bindParam(':cursos_id', $cursos_id);
        return $stmt->execute();
     }

    public function delete($id)
    {
        $conn = BD::connect();

        $grade = $this->findById($id);
        if (!$grade) {
            die("Grade não encontrada.");
    }
    
     
        $sql = $conn->prepare(query: "DELETE FROM grades WHERE id = :id");
        $sql->bindValue(param: ":id", value: $grade->id);
        $sql->execute();


        return true;
    }
}
