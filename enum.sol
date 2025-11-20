// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
//Enum - used in state transitions
contract Order {
    enum Status{
        Pending,
        Shipped,
        Accepted,
        Rejected,
        Canceled
    }
    Status public status;

    function ship() public{
        require(status == Status.Pending);
        status = Status.Shipped;
    }
    function AcceptDelivery() public {
        require(status == Status.Shipped);
        status = Status.Accepted;
    }
    function RejectDelivery() public {
        require(status == Status.Shipped);
        status = Status.Rejected;
    }
    function cancel() public{
        require(status == Status.Pending);
        status = Status.Canceled;
    }
}
