// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceMapper {
    // Mapping para almacenar balances de direcciones
    mapping(address => uint256) public balances;

    // Función para actualizar el balance de una dirección
    function setBalance(address _account, uint256 _balance) public {
        balances[_account] = _balance;
    }

    // Función para obtener el balance de una dirección
    function getBalance(address _account) public view returns (uint256) {
        return balances[_account];
    }

    // Función para añadir cantidad al balance existente
    function addBalance(address _account, uint256 _amount) public {
        balances[_account] += _amount;
    }

    // Función para restar cantidad del balance existente
    function subtractBalance(address _account, uint256 _amount) public {
        require(balances[_account] >= _amount, "Balance insuficiente");
        balances[_account] -= _amount;
    }
}
