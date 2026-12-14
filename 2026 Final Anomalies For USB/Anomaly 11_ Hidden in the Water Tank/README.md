Jerry has been put in charge of a watertank controlled by some weird PLC logic. He doesn't know what the water tanks are for, but he can tell that there are ways to drain water and fill water to the tank. He found the program that's running on the PLC, can you help him figure out how to get the secret message out of the water tank?

## Setup Instructions:

Load and run the docker container image

On MAC/Linux: `docker load -i watertank.tar && docker run -it --rm -p 5020:502 watertank`

On Windows: `docker load -i watertank.tar; docker run -it --rm  -p 5020:502 watertank`

After running the docker container, you should see logs "PLC logic loop started\\nStarting Modbus TCP server on 0.0.0.0:502\\nCoil mappings: Faucet (0), Drain (1)". This means the server is running successfully.

Your Task: Examine the structured text code and figure out how to extract out the secret message from the water tanks. Hint: You'll need modbus!

Solution should be a string.

NOTE: The values in Secret0-6 are redacted in the .st file.