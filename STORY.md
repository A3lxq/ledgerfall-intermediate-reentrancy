# Case File 3: ReentrantVault

Ledgerfall Labs' savings vault sends a withdrawal's ETH out before it
updates its own books. It's a sequencing mistake as old as smart
contracts themselves, and Wren Castellano has read about it in every
audit report ever written about this industry -- which is exactly why
finding it live, in a contract that's been in production for two
years, still gets written up in full.

A withdrawal is a message. If the account on the other end of that
message is a contract, and that contract's fallback function calls
straight back into `withdraw` before the vault gets around to zeroing
the balance it was about to zero anyway, the vault will happily agree
to send the same balance out again. And again, for as long as its
real ETH holds out.
