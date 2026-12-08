# UU on Linux

Run NetEase’s official Steam Deck booster core on x86-64 Linux. Choose and start boosts from the official [UU console app](https://uu.163.com/console/). Tested on Linux Mint 22.3 with UU core v14.14.4.

## Fresh install

[Download and unpack the project ZIP](https://github.com/GowangInc/uu-linux/archive/refs/heads/main.zip), or clone this repository. From the project folder, review [`install.sh`](install.sh), then run it as your normal user:

```sh
sh ./install.sh
```

The script verifies the systemd unit and a pinned archive downloaded directly from NetEase before asking for `sudo`. It starts the service once, leaves boot startup disabled, and refuses to overwrite an existing installation or pairing. It does not start a game boost.

**[Full setup guide →](https://gowanginc.github.io/uu-linux/)** Requirements, phone pairing, optional startup at boot, and how to stop the service.
