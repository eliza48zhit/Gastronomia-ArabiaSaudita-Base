// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title Gastronomia_ArabiaSaudita
 * @dev Registro de tecnicas de saturacion de granos y gestion de especias.
 * Seguridad: Sistema de gobernanza restringido (1 voto por wallet).
 * Serie: Sabores de Asia (#5)
 */
contract Gastronomia_ArabiaSaudita {

    struct Plato {
        string nombre;
        string ingredientes;
        string preparacion;
        uint256 nivelSaturacionEspecias; // Intensidad de la mezcla (1-100)
        uint256 tiempoHidratacionGrano;  // Minutos de remojo del arroz
        bool usaLoomi;                   // Validador de limon negro seco
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public registroCulinario;
    // Control de votacion: platoId => wallet => haVotado
    mapping(uint256 => mapping(address => bool)) public hasVoted;
    
    uint256 public totalRegistros;
    address public owner;

    constructor() {
        owner = msg.sender;
        // Inauguramos con el Kabsa (Ingenieria de la Saturacion)
        registrarPlato(
            "Kabsa", 
            "Arroz de grano largo, carne, Loomi, canela, clavo, cardamomo.",
            "Coccion del arroz en el caldo de la carne para maxima absorcion de lipidos y aromas.",
            95, 
            30, 
            true
        );
    }

    function registrarPlato(
        string memory _nombre, 
        string memory _ingredientes,
        string memory _preparacion,
        uint256 _saturacion, 
        uint256 _hidratacion,
        bool _loomi
    ) public {
        require(bytes(_nombre).length > 0, "Nombre requerido");
        totalRegistros++;
        registroCulinario[totalRegistros] = Plato({
            nombre: _nombre,
            ingredientes: _ingredientes,
            preparacion: _preparacion,
            nivelSaturacionEspecias: _saturacion,
            tiempoHidratacionGrano: _hidratacion,
            usaLoomi: _loomi,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        require(!hasVoted[_id][msg.sender], "Solo se permite un voto por wallet");
        
        registroCulinario[_id].likes++;
        hasVoted[_id][msg.sender] = true;
    }

    function darDislike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        require(!hasVoted[_id][msg.sender], "Solo se permite un voto por wallet");
        
        registroCulinario[_id].dislikes++;
        hasVoted[_id][msg.sender] = true;
    }
}
