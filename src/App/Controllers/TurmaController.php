<?php

namespace App\Controllers;


class TurmaController
{
    public function cadastro()
    {
        $loader = new \Twig\Loader\FilesystemLoader(__DIR__ . '/../Views');
        $twig = new \Twig\Environment($loader, [
            'cache' => false, // Desativar cache para desenvolvimento
        ]);

        $disciplina = new \App\Models\Disciplina();
        $disciplinas = $disciplina ->getAll();
        
        $professor = new \App\Models\Professor();
        $professores = $professor ->getAll();

        $curso = new \App\Models\Curso();
        $cursos = $curso ->getAll();
        
        
 

        echo $twig->render('turma/cadastro.html.twig', [
            'titulo' => 'Cadastro de Turma',
            'mensagem' => 'Preencha os dados da turma',
            'disciplinas' => $disciplinas,
            'professores' => $professores,
            'cursos' => $cursos,
        ]);
    }

    public function listar()
    {
        $loader = new \Twig\Loader\FilesystemLoader(__DIR__ . '/../Views');
        $twig = new \Twig\Environment($loader, [
            'cache' => false, // Desativar cache para desenvolvimento
        ]);
        $turmaModel = new \App\Models\Turma();
        $turmas = $turmaModel->getAll();

        $professorModel = new \App\Models\Professor();
        $professores = $professorModel->getAll();
        
        echo $twig->render('turma/listar.html.twig', [
            'titulo' => 'Lista de Turmas',
            'turmas' => $turmas,
            'professores' => $professores,
        ]);

    }

   public function save()
    { 
        $turmaModel = new \App\Models\Turma();  

        $codigo_turma= filter_input(INPUT_POST, 'codigo_turma');
        $periodo = filter_input(INPUT_POST, 'periodo');
        $semestre = filter_input(INPUT_POST, 'semestre');
        $sigla = filter_input(INPUT_POST, 'sigla');
        $sala = filter_input(INPUT_POST, 'sala');
        $dias_aulas = filter_input(INPUT_POST, 'dias_aulas');
        $professor = filter_input(INPUT_POST, 'professor_id');
        $disciplina = filter_input(INPUT_POST, 'disciplina_id');
        $cursos_id = filter_input(INPUT_POST, 'cursos_id');

         $id = $turmaModel->save($codigo_turma, $periodo, $semestre, $sigla, $sala, $dias_aulas, $professor, $disciplina, $cursos_id);
        if ($id) {
            header("Location: /turma/lista");
            exit;
        
    }
    }
      
     public function atualizar($id)
     {
         $turmaModel = new \App\Models\Turma();
        $turma = $turmaModel->findById($id);

         if (!$turma) {
             die("Turma não encontrada.");
         }

        $loader = new \Twig\Loader\FilesystemLoader(__DIR__ . '/../Views');
        $twig = new \Twig\Environment($loader, [
            'cache' => false, // Desativar cache para desenvolvimento
        ]);

        echo $twig->render('turma/tualizar.html.twig', [
            'titulo' => 'Editar Turma',
            'turma' => $turma,
        ]);

    }
       
        public function update($id)
    {
        $turmaModel = new \App\Models\Turma();

        $codigo_turma= filter_input(INPUT_POST, 'codigo_turma');
        $periodo = filter_input(INPUT_POST, 'periodo');
        $semestre = filter_input(INPUT_POST, 'semestre');
        $sigla = filter_input(INPUT_POST, 'sigla');
        $sala = filter_input(INPUT_POST, 'sala');
        $dias_aulas = filter_input(INPUT_POST, 'dias_aulas');

         $id = $turmaModel->save($codigo_turma, $periodo, $semestre, $sigla, $sala, $dias_aulas);
        
        if ($ok) {
            header("Location: /turma/lista");
            exit;
        } else {
            die("Erro ao atualizar o Turma. Por favor, tente novamente.");
        }
    }

    public function confirmarExclusao($id)
    {
        $turmaModel = new \App\Models\Turma();
        $turma = $turmaModel->findById($id);

        if (!$turma) {
            die("Turma não encontrado.");
        }

        $loader = new \Twig\Loader\FilesystemLoader(__DIR__ . '/../Views');
        $twig = new \Twig\Environment($loader, [
            'cache' => false, // Desativar cache para desenvolvimento
        ]);

        echo $twig->render('turma/excluir.html.twig', [
            'titulo' => 'Confirmar Exclusão',
            'turma' => $turma
        ]);
    }

        public function delete($id)
        {
        $turmaModel = new \App\Models\Turma();
        $turma = $turmaModel->findById($id);

        if (!$turma) {
            die("Turma não encontrada.");

        }
        $turmaModel ->delete(id: $turma->id); 

            header(header: "Location: /turma/lista");
            exit;
        
    }
}

