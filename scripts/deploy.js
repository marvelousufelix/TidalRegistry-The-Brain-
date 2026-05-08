const hre = require("hardhat");

async function main() {
  const registry = await hre.ethers.deployContract("TidalRegistry");

  await registry.waitForDeployment();

  console.log(
    `TidalRegistry deployed to ${registry.target}`
  );
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
