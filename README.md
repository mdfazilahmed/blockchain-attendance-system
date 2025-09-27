# Simple Blockchain Attendance System By Mohammed Fazil Ahmed

**What this is**
- Minimal example of an attendance system using an Ethereum smart contract (Solidity) + simple frontend.
- Intended for local development with Hardhat (or any EVM compatible dev environment).
- Not production-ready. Educational/demo project.

**Requirements**
- Node.js (16+), npm
- Hardhat (`npm install --save-dev hardhat`)
- An Ethereum wallet (e.g., MetaMask) for frontend interaction
- Optional: `npx hardhat node` to run a local node

**Quick start (local)**
1. `npm init -y`
2. `npm install --save-dev hardhat @nomiclabs/hardhat-ethers ethers`
3. Copy the `contracts/Attendance.sol`, `hardhat.config.js`, and `scripts/deploy.js` into your project.
4. Run a local node: `npx hardhat node`
5. In another terminal, deploy to local node: `npx hardhat run --network localhost scripts/deploy.js`
6. Open `frontend/index.html` in a browser (serve it with a local server like `npx http-server frontend`).
7. Connect MetaMask to the local node and interact.

**Project structure**
- contracts/Attendance.sol    -- Solidity contract
- scripts/deploy.js          -- deployment script (Hardhat)
- hardhat.config.js          -- Hardhat config for localhost
- frontend/index.html        -- Simple UI to mark/check attendance
- package.json               -- sample dev dependencies (not exhaustive)

**Notes**
- This example stores attendance on-chain as `mapping(address => bool)` per date string.
- For simplicity dates are handled as strings (e.g., "2025-09-27"). In production use timestamps or more robust scheme.
- Gas costs and privacy considerations are not handled.
