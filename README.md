<p align="center">
  <img src="docs/images/banner.svg" alt="GeiserX Umbrel App Store" width="100%">
</p>

<h1 align="center">GeiserX Umbrel App Store</h1>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/GeiserX/umbrel-app-store?style=flat-square" alt="License"></a>
</p>

GeiserX Umbrel App Store is a community app store for [umbrelOS](https://umbrel.com). It installs [CashPilotClub](https://github.com/GeiserX/CashPilot) on an Umbrel home server.

CashPilot is now CashPilotClub. Only the name changed: the app id `geiserx-cashpilot` and the images stay the same, so installed apps keep updating.

## Features

- CashPilotClub 3.7.0, pinned by image digest.
- The package installs the dashboard, a Docker socket proxy and a worker on the Umbrel. You can deploy earning services without a second machine.
- Only the socket proxy mounts umbrelOS's Docker socket, read-only. The worker gets a filtered socket that refuses privileged containers, host folders and every container it did not create. The dashboard holds no socket.
- The worker also fences the services it deploys off your home network and the Umbrel when it can. That fence is not tested on umbrelOS yet. When it is missing, the Fleet page says so and the worker refuses deploys until it is back.
- Umbrel's app password is the CashPilotClub setup token on the first visit. After that, you choose your own owner username and password.
- Umbrel creates a fleet key for the app. CashPilotClub workers use it to connect to the dashboard.

## Quick start

1. In umbrelOS, open the **App Store**.
2. Click the **⋯** menu and select **Community App Stores**.
3. Paste `https://github.com/GeiserX/umbrel-app-store` and click **Add**.
4. Open the GeiserX store and install **CashPilotClub**.

On the first visit, CashPilotClub asks for a setup token. Enter the password that Umbrel shows for the app. Then create your CashPilotClub owner account.

## The worker on your Umbrel

The app runs a worker named `umbrel` next to the dashboard. It connects on its own, so the catalog can deploy earning services (bandwidth sharing, storage, compute and mining) on the Umbrel from the first visit. Umbrel updates the worker together with the app; the dashboard never updates it.

To run services on more machines, install a worker on another Linux machine or virtual machine on your private network and connect it from the dashboard's Fleet page. The worker setup is in the CashPilotClub [Getting started](https://github.com/GeiserX/CashPilot/blob/main/docs/getting-started.md) guide.

Before you uninstall the app, remove each service from the dashboard. umbrelOS uninstalls an app by stopping it and deleting its data, and it runs no uninstall step that could remove the services. A service left behind keeps running without the worker that manages it. CashPilotClub's [uninstall guide](https://github.com/GeiserX/CashPilot/blob/main/docs/uninstall.md) removes any that are left, from a terminal on the Umbrel.

### Cleaning up on Umbrel after uninstall

If you uninstalled CashPilotClub from umbrelOS while earning services were still deployed, run these commands in a terminal on your Umbrel to remove leftover containers, the isolation network, and the filtered-socket volume while keeping your service data volumes intact:

```sh
# 1. Stop and remove any leftover CashPilot-managed earner containers
docker ps -a --filter label=cashpilot.managed=true -q | xargs -r docker stop
docker ps -a --filter label=cashpilot.managed=true -q | xargs -r docker rm -f

# 2. Remove the CashPilot isolation network if still present (and flush any leftover firewall rules per the uninstall guide)
docker network ls -q --filter label=cashpilot.isolation=managed | xargs -r docker network rm

# 3. Remove the filtered Docker socket volume (service data volumes are untouched)
docker volume rm geiserx-cashpilot_docker_api 2>/dev/null || true
```

The dashboard can command its workers. Keep it on your LAN or VPN.

## Related projects

[CashPilotClub](https://github.com/GeiserX/CashPilot) and the GeiserX [Runtipi app store](https://github.com/GeiserX/runtipi-appstore).

Questions and ideas: [GitHub Discussions](https://github.com/GeiserX/CashPilot/discussions) or the [Discord server](https://discord.gg/UzsZYAh2yk).

## Useful tools & discounts

If you run CashPilotClub on Umbrel, these tools and discounts can help:

- **[Seeed Studio](https://www.seeedstudio.com/?ref=z9chjIn)**: mini PCs and single-board computers that can run a CashPilotClub worker next to your Umbrel.
- **[FreshMiners](https://freshminers.com/?ref=35)**: network devices and homelab hardware, shipped from the EU.
- **[Koinly](https://koinly.io/?via=FFF185D5)**: crypto tax reports for the tokens that your services pay out.
- **[CoinTracking](https://cointracking.info?ref=G962413)**: **10% off** paid plans, for crypto tax reports and portfolio tracking.
- **[BitBox](https://bitbox.swiss/?ref=zqjjajhn)**: an open-source hardware wallet for your payout addresses.
- **[CashPilotClub](https://github.com/GeiserX/CashPilot)**: the self-hosted dashboard this store installs. Its repo has the worker, the Compose setup and the other install options.
- More tools and discounts across GeiserX projects: **[geiserx.github.io/referrals](https://geiserx.github.io/referrals/)**.

<sub>Some links above may be affiliate links. If you use them, the author may earn a small commission at no extra cost to you, which helps keep this project maintained. Direct support: [GitHub Sponsors](https://github.com/sponsors/geiserx) · [Buy Me a Coffee](https://www.buymeacoffee.com/geiser).</sub>

## License

[MIT](LICENSE)
