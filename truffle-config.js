module.exports = {
    networks: {
        development: {
            host: "127.0.0.1",
            port: 7545,
            network_id: "*" // accepte tous les network id
        }
    },
    compilers: {
        solc: {
            version: "0.5.16"
        }
    }
};