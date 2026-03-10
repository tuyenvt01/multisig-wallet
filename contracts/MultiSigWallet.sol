// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MultiSigWallet {

    address[] public owners;
    uint public required;

    struct Transaction{
        address to;
        uint value;
        bool executed;
        uint confirmations;
    }

    Transaction[] public transactions;

    mapping(uint => mapping(address => bool)) public approved;

    modifier onlyOwner(){
        bool isOwner=false;
        for(uint i;i<owners.length;i++){
            if(owners[i]==msg.sender){
                isOwner=true;
            }
        }
        require(isOwner,"not owner");
        _;
    }

    constructor(address[] memory _owners,uint _required){

        owners=_owners;
        required=_required;
    }

    receive() external payable {}

    function submit(address to,uint value) external onlyOwner {

        transactions.push(Transaction({
            to:to,
            value:value,
            executed:false,
            confirmations:0
        }));
    }

    function confirm(uint txId) external onlyOwner {

        require(!approved[txId][msg.sender]);

        approved[txId][msg.sender]=true;

        transactions[txId].confirmations++;
    }

    function execute(uint txId) external {

        Transaction storage txData=transactions[txId];

        require(txData.confirmations>=required);
        require(!txData.executed);

        txData.executed=true;

        payable(txData.to).transfer(txData.value);
    }
}
