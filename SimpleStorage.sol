// SPDX-License-Identifier: MIT
pragma solidity 0.8.30; //version

contract SimpleStorage {

    uint256 myNumber;

    //uint256[] listOfNumbers;
    struct Person{
        uint256 number;
        string name;
    }

    //Person public myFriend = Person(7, "Pat");
    // Person public pat = Person({number: 7, name: "Pat"});
    // Person public john = Person({number: 7, name: "John"});
    
    // dynamic array
    Person[] public listOfPeople; 

    // mapping
    mapping(string => uint256) public nameToNumber;

    function store(uint256 _number) public {
        myNumber = _number;
    }

    // view & pure
    function retive() public view returns(uint256) {
        return myNumber;
    }

    // calldata, memory, storage
    function addPerson(string memory _name, uint256 _number) public {
        // Person memory newPerson = Person(_number, _name);
        // listOfPeople.push(newPerson);
        listOfPeople.push(Person(_number, _name));
        nameToNumber[_name] = _number;
    }
}
