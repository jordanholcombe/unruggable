# Product Requirements Document: Unruggable Token Creator

## Introduction/Overview

The Unruggable Token Creator is a web-based interface within the app.sneeddao.com ecosystem that empowers any Sneed/ICP user to create truly unruggable tokens without coding knowledge. By integrating with existing SneedLock mechanisms and transferring control to SneedDAO, this feature eliminates the possibility of rug pulls while making token creation accessible to non-technical entrepreneurs and community leaders.

The core problem this solves is the widespread issue of token creators having the ability to drain liquidity or manipulate their tokens post-launch, which has eroded trust in the DeFi ecosystem. This tool ensures tokens are trustworthy from day one.

## Goals

1. Enable zero-code token creation for all users in the Sneed/ICP ecosystem
2. Achieve 100% rug-pull prevention for tokens created through the platform
3. Integrate seamlessly with existing SneedLock and SneedDAO infrastructure
4. Provide complete transparency through indexer integration and open-source code
5. Streamline the path from token creation to liquidity provision on ICPSwap
6. Build trust in the Sneed ecosystem through verifiable unruggable mechanisms

## User Stories

1. **As a non-technical entrepreneur**, I want to create a token for my community without learning to code, so that I can focus on building my project rather than technical implementation.

2. **As a community leader**, I want to launch a DAO token that my community can trust won't be rug-pulled, so that I can build genuine long-term value.

3. **As an experienced developer**, I want a convenient UI for token creation that handles all the security best practices automatically, so that I can deploy tokens quickly without writing boilerplate code.

4. **As a token investor**, I want to verify that a token is unruggable by checking its creation source and locked liquidity, so that I can invest with confidence.

5. **As a token creator**, I want to lock team tokens and liquidity according to a vesting schedule, so that I can demonstrate long-term commitment to my holders.

## Functional Requirements

### Core Token Creation
1. The system must support creation of both ICRC-1 and ICRC-2 standard tokens
2. The system must use the Pan-industrial ICRC-1,2,3 token ledger for all created tokens
3. The system must provide a multi-step guided wizard with clear explanations for each step
4. The system must allow configuration of:
   - Token name and symbol
   - Total supply and decimals
   - Initial token distribution
   - Vesting schedules (integrated with SneedLock)
   - Basic tokenomics parameters

### Anti-Rug Mechanisms
5. The system must automatically transfer canister control to SneedDAO upon token creation
6. The system must integrate with SneedLock for:
   - Locking liquidity pools
   - Time-locking team token allocations
7. The system must ensure all token smart contracts are open-source and verifiable
8. The system must provide transparent on-chain proof of all anti-rug mechanisms

### Indexer and Transparency
9. The system must integrate with an indexer (preferably reusing ICP SNS indexer) to display:
   - All token holders and their positions
   - Largest token positions
   - Token distribution metrics
   - Locked liquidity status
10. The system must provide a public dashboard showing all tokens created through the platform

### Post-Creation Features
11. The system must provide a token dashboard for creators showing:
    - Token analytics and metrics
    - Holder distribution
    - Liquidity status
    - Trading volume (when applicable)
12. The system must allow creators to manage remaining configurable settings (if any)
13. The system must facilitate liquidity pool creation on ICPSwap
14. The system must generate marketing materials including:
    - HTML banners
    - Embeddable cards
    - Token information widgets
    - Social media templates

### Integrations
15. The system must integrate with existing Sneed DAO governance tools
16. The system must integrate with ICPSwap for DEX liquidity provision
17. The system must include social features for token promotion within the Sneed ecosystem

### Payment and Fees
18. The system must charge a fixed fee in ckUSDC for token creation
19. The system must clearly display all fees before token creation
20. The system must handle fee collection and processing automatically

## Non-Goals (Out of Scope)

- NFT creation functionality
- Cross-chain token deployment
- Automated market making features beyond basic liquidity provision
- Token migration tools
- Integration with non-ICP wallets
- AI-generated marketing content
- Custom token standards beyond ICRC-1 and ICRC-2
- Anti-whale mechanisms or maximum transaction limits

## Design Considerations

### User Interface
- Multi-step wizard with progress indicator
- Clear, jargon-free explanations at each step
- Preview of final token configuration before deployment
- Visual confirmation of anti-rug mechanisms
- Responsive design for mobile and desktop

### User Experience
- Estimated time to complete (e.g., "10 minutes to launch your token")
- Tooltips and help text for complex concepts
- Template options for common token configurations
- Clear warning messages for irreversible actions
- Success celebration screen post-creation with next steps

## Technical Considerations

### Dependencies
- Integration with existing SneedLock smart contracts
- Integration with SneedDAO governance contracts
- Pan-industrial ICRC-1,2,3 token ledger implementation
- ICPSwap API/SDK for liquidity pool creation
- Indexer service (ICP SNS indexer or equivalent)

### Security
- All token contracts must be auditable and open-source
- Automated security checks before deployment
- Rate limiting to prevent spam token creation
- Secure handling of ckUSDC payments

### Performance
- Token creation should complete within 60 seconds
- Dashboard data should update in near real-time
- Indexer queries should return within 2 seconds

## Success Metrics

### Primary Metric
- **Zero rug pulls**: 0% of tokens created through the platform should experience rug pulls

### Secondary Metrics
- Number of tokens successfully created per month
- Percentage of created tokens that achieve >$10,000 in locked liquidity
- Creator retention rate (creators who create multiple tokens)
- Average time from token creation to liquidity provision
- User satisfaction score (>4.5/5 stars)
- Percentage of tokens that remain active after 6 months

## Open Questions

1. What should the exact ckUSDC fee amount be for token creation?
2. Should there be different fee tiers based on token features or supply?
3. What specific social features should be included for token promotion?
4. Should creators be able to customize the marketing material templates?
5. What level of ICPSwap integration is needed (API vs iframe vs redirect)?
6. Should there be a testnet option for creators to practice?
7. What governance proposal format is needed for SneedDAO control transfer?
8. Are there specific compliance or legal disclaimers needed?
9. Should there be a maximum number of tokens a single user can create?
10. What support documentation and tutorials are needed at launch?