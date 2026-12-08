# UU on Linux

Run NetEase’s official Steam Deck booster core on x86-64 Linux. Choose and start boosts from the official [UU console app](https://uu.163.com/console/). Tested on Linux Mint 22.3 with UU core v14.14.4.

## Fresh install

[Download and unpack the project ZIP](https://github.com/GowangInc/uu-linux/archive/refs/heads/main.zip), or clone this repository. From the project folder, review [`install.sh`](install.sh), then run it as your normal user:

```sh
sh ./install.sh
```

The only download the installer makes is the pinned archive from NetEase. Before asking for `sudo`, it verifies both the archive and the bundled unit. With `sudo`, it installs under `/opt/uu-linux` and `/etc/systemd/system/`, runs `systemctl daemon-reload`, and starts `uu-linux.service`.

It does not install dependencies, overwrite an existing setup, sign in, pair the device, start a game boost, or enable boot startup. [See exactly what the installer does](https://gowanginc.github.io/uu-linux/#installer-actions), including what the running NetEase core does separately.

**[Full setup guide →](https://gowanginc.github.io/uu-linux/)** Requirements, phone pairing, optional startup at boot, and how to stop the service.
