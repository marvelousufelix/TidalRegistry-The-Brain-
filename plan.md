# The Wave Program: Contribution Plan

The **Wave Program** is the engine driving the evolution of the **TidalRegistry**. It operates on a structured, sprint-based model where the core maintainers ("The Brain") define scoped work items that community contributors can execute during active "Waves."

## How It Works
Work is managed through **GitHub Issues**, each meticulously scoped to ensure clarity and impact. Maintainers post these issues at the start of a sprint cycle, and contributors claim them to build out the ecosystem.

## Types of Work Posted

### 1. Core Protocol Development (Solidity)
Focuses on the evolution of the TidalRegistry smart contracts and any adjacent protocol logic.
- **New Features**: Implementing new state transitions, adding support for different contribution types, or optimizing gas costs.
- **Logic Refinement**: Enhancing the "Wave" state machine to handle more complex edge cases or governance overrides.

### 2. Testing & Security
Quality assurance is paramount for smart contract systems.
- **Unit & Integration Testing**: Expanding the Hardhat/Mocha test suite to cover 100% of the codebase.
- **Fuzzing & Invariant Testing**: Writing scripts to stress-test the registry against unexpected inputs.
- **Audit Preparation**: Cleaning up code patterns and addressing potential vulnerabilities identified in internal reviews.

### 3. Tooling & Automation
Building the infrastructure that makes interacting with the registry seamless.
- **Deployment Scripts**: Creating robust Hardhat scripts for multi-network deployments (Goerli, Mainnet, L2s).
- **Subgraphs & Indexing**: Building or updating subgraphs to make registry data easily queryable for front-end applications.
- **CLI Tools**: Developing utility scripts for maintainers to manage Waves directly from the terminal.

### 4. Documentation & Technical Writing
Ensuring the project is accessible to developers and users.
- **Technical Specifications**: Documenting the internal logic of the Registry and Wave lifecycle.
- **Contributor Guides**: Improving the onboarding process for new developers joining the Wave Program.
- **API Reference**: Maintaining clear documentation for the public functions and events of the contracts.

### 5. Bug Fixes & Optimization
Maintaining the health and performance of the existing codebase.
- **Critical Patches**: Rapidly addressing any logic flaws or security risks discovered in production or testing.
- **Gas Optimization**: Refactoring existing code to minimize transaction costs for users and maintainers.

## Sprint Cycles
The program operates in defined "Waves" (sprints). At the beginning of each Wave:
1.  **Scoping**: Maintainers label issues as `Wave-Active` and assign difficulty/impact scores.
2.  **Assignment**: Contributors pick up issues and submit Pull Requests.
3.  **Review**: Maintainers provide feedback and merge successful contributions.
4.  **Finalization**: At the end of the Wave, the Registry state is updated to reflect the progress made.
