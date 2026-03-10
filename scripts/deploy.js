const hre = require("hardhat");

async function main() {

  // Ví dụ deploy Staking contract
  const stakingToken = "0xYourTokenAddress";   // token stake
  const rewardRate = hre.ethers.parseUnits("1", 18); 

  const Staking = await hre.ethers.getContractFactory("Staking");

  const staking = await Staking.deploy(
    stakingToken,
    rewardRate
  );

  await staking.waitForDeployment();

  const address = await staking.getAddress();

  console.log("Staking contract deployed to:", address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
