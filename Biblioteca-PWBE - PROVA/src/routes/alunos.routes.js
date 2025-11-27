const express = require("express");
const router = express.Router();

const AlunoController = require("../controllers/alunos.controller");

router.get("/aluno/listar", AlunoController.listarAluno);
router.post("/aluno/cadastrar", AlunoController.cadastrarAluno);
router.delete("/aluno/delete/:id_aluno", AlunoController.excluirAluno);
router.put("/aluno/atualizar", AlunoController.atualizarAluno);
router.get("/aluno/tota-por-aluno", AlunoController.totalPorAluno);


module.exports = router;
