const HelloWorld = artifacts.require("HelloWorld");

contract("HelloWorld", () => {
    it("Hello World Testing", async () => {
        const helloWorld = await HelloWorld.deployed();
        
        // On modifie le nom
        await helloWorld.setName("User Name");
        
        // On récupère le nom
        const result = await helloWorld.yourName();
        
        // On vérifie que le nom est bien celui qu'on a mis
        assert(result === "User Name");
    });
});