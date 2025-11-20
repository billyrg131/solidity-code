const Web3 = require('web3');
// Dai Stablecoin ABI
const abi = require('./abi.json');
const INFURA_URL =
	'wss://mainnet.infura.io/ws/v3/9fbafc1c85904a25b20f78adda84b689';

const web3 = new Web3(new Web3.providers.WebsocketProvider(INFURA_URL));

//Address of SAI stablecoin
//0x89d24A6b4CcB1B6fAA2625fE562bDD9a23260359

// Address of Dai Stablecoin
// 0x6B175474E89094C44Da98b954EedeAC495271d0F
const address = '0x6B175474E89094C44Da98b954EedeAC495271d0F';

async function main() {
	const contract = new web3.eth.Contract(abi, address);

	console.log('Subscribe to Transfer event');

	contract.events.Transfer(
		{
			// filter by sender
			//src: "0x39755357759ce0d7f32dc8dc45414cca409ae24e"
			filter: { src: '0x2f92aB98a7acb9d0bBB4F654cD5509940B3F3bE7' },
		},
		(error, log) => {
			if (error) {
				console.log('Error', error);
			}

			console.log('Log', log);
		}
	);
}

main();
