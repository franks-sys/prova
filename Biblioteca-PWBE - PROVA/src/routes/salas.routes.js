const express = require("express");
const router = express.Router();

const SalasController = require("../controllers/salas.controller");

router.get("/sala/listar", SalasController.listarSala);
router.post("/sala/cadastrar", SalasController.cadastrarSala);
router.delete("/sala/delete/:id_sala", SalasController.excluirSala);
router.put("/sala/atualizar", SalasController.atualizarSala);
router.get("/sala/total-por-sala", SalasController.totalPorSala);


module.exports = router;
