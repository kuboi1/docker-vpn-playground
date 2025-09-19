# Docker VPN playground

## Usage

Connect to a VPN server and play around, all inside a docker container!
* Start the container and exec into it with bash.
* Once you're done you can safely exit the container and return to your host network.
* You can exec into it again at any point.
* If you have no more use for it you can just stop it and it's like nothing ever happened.

## Run
1. Add an .ovpn config to the config/ directory. <code>config/myvpn.ovpn</code>
2. Copy the .env.example file into .env and update the VPN env variable to the name of your config file without the extension. <code>VPN=myvpn</code>
3. Copy the packages.yml.example into packages.yml and add any extra packages you want installed in the container other than the ones already defined in the **Dockerfile** RUN command.
4. Start the container <code>docker compose up -d</code>
5. Exec into the container with bash <code>sudo docker exec -it vpn-playground bash</code>
6. **Play around!**
7. Exit out of the container with <code>exit</code>
8. The container will keep running connected to the vpn server ready for you to exec into it again (see step 5).
9. You can stop the container with <code>docker compose down</code>. This closes the vpn connection and stops the container.

## Config
* The **VPN** variable inside the .env file specifies which .ovpn config will be used for vpn connection.
* Extra packages to be installed inside the container can be specified under the **packages:** field inside packages.yml. Leave only the packages: line if you don't want any extra packages installed.
* You can put all directories and files you want to be accessible inside the container into the *playground-files* directory

## Current limitations
* This setup currently works **only** with vpns that do not require extra authentication not included inside the .ovpn file.
