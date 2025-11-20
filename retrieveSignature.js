// Check if ethereum object is available
if (typeof window.ethereum !== 'undefined') {
  console.log('MetaMask is installed!');

  // Request account access
  ethereum.request({ method: 'eth_requestAccounts' })
    .then((accounts) => {
      const account = accounts[0];
      console.log('Connected account:', account);

      // Get the chain ID
      ethereum.request({ method: 'eth_chainId' })
        .then((chainId) => {
          console.log('Chain ID:', chainId);
        });

      // Get the account balance
      ethereum.request({ method: 'eth_getBalance', params: [account, 'latest'] })
        .then((balance) => {
          console.log('Balance:', balance);
        });
      //Get signature
      ethereum.request({
        "method": "personal_sign",
        "params": [
          "0x506c65617365207369676e2074686973206d65737361676520746f20636f6e6669726d20796f7572206964656e746974792e", //messagehash
          "0x4B0897b0513FdBeEc7C469D9aF4fA6C0752aBea7" //signer address
        ],
        })
        .then((signature) =>{
          console.log('Signature created:', signature);
        });
    })
    .catch((error) => {
      console.error('Error connecting to MetaMask:', error);
    });
} else {
  console.log('MetaMask is not installed.');
}
