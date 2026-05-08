const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("TidalRegistry", function () {
  let TidalRegistry;
  let registry;

  beforeEach(async function () {
    TidalRegistry = await ethers.getContractFactory("TidalRegistry");
    registry = await TidalRegistry.deploy();
  });

  it("Should launch a wave correctly", async function () {
    const duration = 3600; // 1 hour
    await registry.launchWave(duration);
    
    const wave = await registry.waveRegistry(1);
    expect(wave.id).to.equal(1);
    expect(wave.status).to.equal(1); // Active
  });

  it("Should reflect 'Closed' status after time expires", async function () {
    const duration = 100;
    await registry.launchWave(duration);

    // Fast-forward time
    await network.provider.send("evm_increaseTime", [101]);
    await network.provider.send("evm_mine");

    const status = await registry.checkWaveStatus(1);
    expect(status).to.equal(2); // Closed
  });

  it("Should allow finalization after time expires", async function () {
    const duration = 100;
    await registry.launchWave(duration);

    await network.provider.send("evm_increaseTime", [101]);
    await network.provider.send("evm_mine");

    await registry.finalizeWave(1);
    const wave = await registry.waveRegistry(1);
    expect(wave.status).to.equal(3); // Finalized
  });

  it("Should fail to finalize before time expires", async function () {
    const duration = 1000;
    await registry.launchWave(duration);

    await expect(registry.finalizeWave(1)).to.be.revertedWith("Wave duration has not expired");
  });
});
