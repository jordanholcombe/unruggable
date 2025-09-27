import Principal "mo:base/Principal";
import Blob "mo:base/Blob";
import Nat "mo:base/Nat";
import Nat8 "mo:base/Nat8";
import Text "mo:base/Text";

module Types {
    
    // Token configuration provided by user
    public type TokenConfig = {
        name: Text;
        symbol: Text;
        decimals: Nat8;
        totalSupply: Nat;
        logo: ?Text; // Optional base64 encoded logo
        fee: Nat; // Transfer fee in smallest unit
        
        // Initial distribution
        teamAllocation: ?{
            amount: Nat;
            vestingPeriod: Nat; // In seconds
        };
        
        // Liquidity settings
        initialLiquidity: ?{
            amount: Nat;
            lockPeriod: Nat; // In seconds
        };
        
        // Payment for token creation
        paymentTxId: Text; // ckUSDC transaction ID
    };
    
    // Result of token creation
    public type TokenCreationResult = {
        #Ok: {
            tokenCanisterId: Principal;
            transactionId: Text;
            explorerUrl: Text;
        };
        #Err: TokenCreationError;
    };
    
    public type TokenCreationError = {
        #InvalidPayment: Text;
        #InvalidConfiguration: Text;
        #DeploymentFailed: Text;
        #InsufficientCycles: Text;
        #Unauthorized: Text;
    };
    
    // Token metadata for tracking created tokens
    public type TokenMetadata = {
        canisterId: Principal;
        name: Text;
        symbol: Text;
        decimals: Nat8;
        totalSupply: Nat;
        creator: Principal;
        createdAt: Int;
        sneedDAOControlled: Bool;
        liquidityLocked: Bool;
    };
    
    // ICRC Account type
    public type Account = {
        owner: Principal;
        subaccount: ?Blob;
    };
    
    // Factory stats
    public type FactoryStats = {
        totalTokensCreated: Nat;
        totalValueLocked: Nat;
        activeTokens: Nat;
    };
    
    // Canister settings for deployment
    public type CanisterSettings = {
        controllers: ?[Principal];
        compute_allocation: ?Nat;
        memory_allocation: ?Nat;
        freezing_threshold: ?Nat;
    };
}
