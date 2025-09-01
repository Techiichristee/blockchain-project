// This setup uses Hardhat Ignition to manage smart contract deployments.
// Learn more about it at https://hardhat.org/ignition

import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";


const initial_Owner = "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"

const Fitech1Module = buildModule("FitechModule", (m) => {
  const initialOwner = m.getParameter("initialOwner", initial_Owner);
  

  const Fitech = m.contract("Fitech", [initialOwner]);

  return { Fitech };
});

export default Fitech1Module;
