//SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

contract B {
    uint256 public num;
    address public sender;
    uint256 public value;

    function setVar(uint256 _num) public payable {
        num = _num;
        sender = msg.sender;
        value = msg.value;
    }

    function getValues() public view returns (uint256, address, uint256) {
        return (num, sender, value);
    }
}

contract A {
    uint256 public num;
    address public sender;
    uint256 public value;

    function setVarbYCall(address _contract, uint256 _num) public payable {
        (bool success, ) = _contract.call(
            abi.encodeWithSignature("setVar(uint256)", _num)
        );
        require(success, "Call failed");
    }

    function setVarbyDelegateCall(
        address _contract,
        uint256 _num
    ) public payable {
        (bool success, ) = _contract.delegatecall(
            abi.encodeWithSignature("setVar(uint256)", _num)
        );
        require(success, "Delegatecall failed");
    }
}
