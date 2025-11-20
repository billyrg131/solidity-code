    async function getMetaMaskAccount() {
      if (typeof window.ethereum !== 'undefined') {
        try {
          // Request account access
          const accounts = await window.ethereum.request({ method: 'eth_requestAccounts' });
          if (accounts.length > 0) {
            console.log('MetaMask Account Address:', accounts[0]);
            return accounts[0];
          } else {
            console.log('No MetaMask accounts connected.');
            return null;
          }
        } catch (error) {
          console.error('Error connecting to MetaMask:', error);
          return null;
        }
      } else {
        console.log('MetaMask is not installed or not detected.');
        return null;
      }
    }

    getMetaMaskAccount();
