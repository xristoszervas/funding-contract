//SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {PriceConverter} from "./PriceConverter.sol";

contract Funding{

    using PriceConverter for uint256;
    uint256 public minAmountDol = 5e18;
    address[] public funders;
    mapping(address => uint256) public AddressToAmountFunded;
    address public owner;
    
    constructor(){
        owner = msg.sender;
    }

    function fund() public payable{
        require(msg.value.getConversionRate() >= minAmountDol, "Not enough funds!");
        funders.push(msg.sender);
        AddressToAmountFunded[msg.sender] += msg.value;
    }

    function withdraw() public OnlyOwner{
        for (uint256 fundersIndex=0; fundersIndex < funders.length ; fundersIndex++){
            address funder = funders[fundersIndex];
            AddressToAmountFunded[funder]=0;
        }
        funders = new address[](0);
        /*
        //transfer
        payable(msg.sender).transfer(address(this).balance);

        //send
        bool sendSuccess = payable(msg.sender).send(address(this).balance);
        require(sendSuccess, "Transaction failed!");
        */
        //call
        (bool CallSuccess, ) = payable(msg.sender).call{value: address(this).balance}("");
        require(CallSuccess,"Call failed!");
    }

    modifier OnlyOwner(){
        require(msg.sender == owner, "Not Authorized!");
        _;
    }

}