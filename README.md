# TidalRegistry (The Brain)

## Overview
**TidalRegistry**, fundamentally known as **"The Brain"**, serves as the mission control for the entire Tidal ecosystem. In a decentralized world where timing is everything, the Registry provides a single, immutable source of truth for the temporal state of funding cycles. 

By abstracting complex time-based logic into a centralized registry, other components of the ecosystem—such as contribution vaults, payout engines, and governance modules—can focus on their specific tasks while relying on "The Brain" to tell them when it's safe to proceed.

---

## Core Concepts

### 1. The "Wave" Lifecycle
A **Wave** represents a discrete window of time during which specific actions (like funding or voting) are permitted. Waves are sequential and managed entirely by the Registry. 

### 2. Temporal Authority
Unlike many systems that rely on decentralized oracles for time, the TidalRegistry uses the `block.timestamp` as its primary reference point. This ensures that every node on the network agrees on the state of a Wave relative to the blockchain's progression.

### 3. State-Driven Security
By implementing a strict State Machine, the Registry prevents critical vulnerabilities like "double-dipping" or premature finalized payouts. If "The Brain" says a Wave is `Active`, no payout contract can move funds.

---

## Architecture: The Deep Dive

### The State Machine
The core logic revolves around the `WaveStatus` enum. Each transition is governed by both explicit function calls and implicit time checks.

#### Status Definitions:
| Status | Meaning | Permitted Actions |
| :--- | :--- | :--- |
| `NonExistent` | ID has not been used. | None (except initialization). |
| `Active` | Funding window is open. | Contributions, Staking. |
| `Closed` | Window expired, pending review. | Review, Calculation. |
| `Finalized` | Wave is complete. | Payouts, Archiving. |

### State Transition Diagram
```mermaid
graph TD
    A[NonExistent] -->|launchWave| B[Active]
    B -->|Time Passes| C[Closed]
    C -->|finalizeWave| D[Finalized]
    B -->|finalizeWave| D
    
    style A fill:#f9f,stroke:#333,stroke-width:2px
    style B fill:#bbf,stroke:#333,stroke-width:2px
    style C fill:#fbb,stroke:#333,stroke-width:2px
    style D fill:#bfb,stroke:#333,stroke-width:2px
```

---

## Key Components & Code Snippets

### 1. Wave Metadata Storage
The registry uses a highly optimized struct to minimize gas costs while maintaining full transparency.

```solidity
struct WaveMetadata {
    uint256 id;           // Unique identifier for the Wave
    uint256 startTime;    // Unix timestamp of launch
    uint256 endTime;      // Unix timestamp of expiry
    WaveStatus status;    // Current lifecycle state
}

mapping(uint256 => WaveMetadata) public waveRegistry;
```

### 2. Launching a Wave
Launching a Wave is an administrative action that sets the clock for the entire ecosystem.

```solidity
/**
 * @dev Initializes a new Wave.
 * @param _duration The length of the funding window in seconds.
 */
function launchWave(uint256 _duration) external {
    waveCounter++;
    waveRegistry[waveCounter] = WaveMetadata({
        id: waveCounter,
        startTime: block.timestamp,
        endTime: block.timestamp + _duration,
        status: WaveStatus.Active
    });
    emit WaveLaunched(waveCounter, _duration);
}
```

### 3. Dynamic Status Checking
Status is not just a static variable; it can be computed based on the current time to provide real-time updates without requiring an on-chain transaction to "close" a wave.

```solidity
function checkWaveStatus(uint256 _id) public view returns (WaveStatus) {
    WaveMetadata memory w = waveRegistry[_id];
    if (w.status == WaveStatus.Active && block.timestamp > w.endTime) {
        return WaveStatus.Closed;
    }
    return w.status;
}
```

---

## Security Considerations
- **Timestamp Manipulation**: While `block.timestamp` can be slightly manipulated by miners, the durations of Waves (usually days or weeks) make this risk negligible for the Tidal ecosystem.
- **Access Control**: Only authorized addresses (e.g., a Governance contract or a Multisig) should have the permission to call `launchWave` and `finalizeWave`.
- **Reentrancy**: Although these functions are simple, they should follow the Checks-Effects-Interactions pattern to maintain the highest security standards.

---

## Technical Stack
- **Solidity ^0.8.20**: Leveraging the latest EVM features and security improvements.
- **Hardhat**: For development, testing, and deployment.
- **Chai/Ethers.js**: For robust unit testing and blockchain interaction.
- **Mermaid.js**: For architectural visualization within the documentation.

---

## Future Roadmap
- [ ] **Multi-Phase Waves**: Support for nested cycles within a single Wave.
- [ ] **Cross-Chain Synchronization**: Allowing "The Brain" to dictate timing across multiple L2s.
- [ ] **Dynamic Durations**: Automatic adjustment of Wave lengths based on ecosystem participation.

---

## Project Structure
- `contracts/`: Smart contract source files.
  - `Project1_Registry.sol`: The core logic for Wave management.
- `test/`: Comprehensive test suite.
  - `Registry.test.js`: Validates state transitions and timing logic.
- `scripts/`: Deployment and automation.
  - `deploy.js`: Script to deploy the TidalRegistry.
- `.gitignore`: Standard exclusion patterns.

---

## Getting Started
(Note: Scaffolding in progress. Configuration files will be added soon.)

1. **Install Dependencies**: `npm install`
2. **Compile Contracts**: `npx hardhat compile`
3. **Run Tests**: `npx hardhat test`
4. **Deploy**: `npx hardhat run scripts/deploy.js --network <network_name>`
