import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("ERC1155Module", (m) => {
  const erc1155 = m.contract("MyERC1155");

  return { erc1155 };
});