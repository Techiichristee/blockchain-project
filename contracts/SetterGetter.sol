// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.22;

contract SetterGetter{

string  name;
uint256 age;

function setName(string memory _name) public {
    name = _name;
}
function setAge(uint256 _age) public {
    age = _age;
}
function viewName() public view returns(string memory _name) {
    _name = name;
    return name;
}
function viewAge() public view returns(uint256 _age) {
    _age = age;
    return _age;
}
}
