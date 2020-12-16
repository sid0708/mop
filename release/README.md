
This contains the compiled nar files built based on different `pulsar` and `mop` versions

### Release Instruction

1. Follow `mop` maven build instruction to create the nar file for your intended version
2. Make a copy of the existing nar file in the `release/` directory
3. Copy the generated nar file to `release/` directory
4. Update the MakeFile/Dockerfile if needed
5. Build pulsar-mqtt image using `make build`
6. Push the new image to registry
7. Update pulsar image tag in `backend-charts` image list
8. Optionally, update the `pulsar` repo value.yaml for the new image version
