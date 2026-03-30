# Landlord Contract

## Introduction
This is code for the contract that will handle the following:

1. Allow 'room owner' to create a 'rent account'
2. Collecting rent payments
3. Automatically sending rent payments every month to a 'landlord account'
4. Showing information of rent contributions, payments made etc

## Architecture
The contract should be able to handle multiple different tenants with different rent amounts and different rent due dates and different landlord accounts. The rent account that each tenant will make should ideally last until 'room owner' deletes it. (In a later version I could make it so that all or majority of contributors should sign to delete)

I'm thinking there can be a factory contract that deploys a rent account contract for each 'room owner'. The rent account contract will have functions for sending rent payments to landlord account, be able to receive rent contributions, have function for showing amount contributed by each of the contributors. The rent owner will give the addresses of the contributors. The contributors should also only send contributions to one rent account.

For now, I will assume that a rent owner can only create one rent account. The factory account should not be sent funds to, if it is it should forward them to the correct rent account. If no rent account exists the transaction should revert.

## Coding Practices

1. All tests follow the AAA(Arrange, Act, Assert) pattern
2. Named imports are used throughout project
3. Test driven development for RentAccount and RentAccountFactory contract functionalities.
4. An event is emmitted for every storage variable that's updated
5. Indicating variables that are stored in storage, immutable or constant
6. Using CEI (Checks, Effects, Interactions) pattern for functions
7. Reducing gas usage by limiting reads and writes from storage variables and making storage variables private