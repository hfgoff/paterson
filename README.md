# Paterson e-paper Bus Display

## First Time Setup

1. Download Go & Tailscale

```shell
chmod +x install_go_pi.sh \
&& ./install_go_pi.sh
```

```shell
chmod +x install_ts_pi.sh \
&& AUTHKEY="" ./install_ts_go.sh
```

2. Let non-root control the pi gpio and enable SPI

```shell
sudo usermod -aG gpio hunter
sudo raspi-config nonint do_spi 0
```

3. Start it

```shell
cp cmd && .env.example .env
# Add BUSTIME_API_KEY to cmd/.env
sudo ./svc.sh
```

## Making Changes

1. `sudo ./svc.sh`

## Debugging

1. ssh into the service.

2. `journalctl -u bus`

### Enabling Persistent Crash Logs

1. Edit retention limits: `sudo nano /etc/systemd/journald.conf`

2. Set

   ```shell
   Storage=persistent
   SystemMaxUse=200M
   RuntimeMaxUse=50M
   MaxRetentionSec=14day
   ```

3. Restart journald: `sudo systemctl restart systemd-journald`

## Building the Thing

Over the years, and across the internet, I've seen an idea crop up continually: an E-Paper Metro Transit Display.

I initially bought [this][waveshare] 2.7inch E-Ink Display to work on a project displaying Reddit quotes which I saw
in an issue of Make magazine. The project languished, but I held onto the E-Ink Display as well as two Raspberry Pi Zero W's
that I picked up.

I live around a mile from my work in my new apartment. After moving, anticipating the "longer" commute (my previous place was a mere half mile), I built up a commuter bike from the ground. That's a "Building the Thing" for another day. The frame is a 1985 Schwinn Voyageur SP. An old-time, classic, American touring bike. It's sweet.

When winter hit, biking was no longer an option for three reasons. One, the temperature dropped to average below 30 degrees, which is as cold as biking is enjoyable. Two, snowfall meant the bike paths become treacherous and Madison does not plow them. Third, The salt on the roads and the bike paths degrade the vintage paint and lessen the lifetime of all my components. Luckily, Madison received $110M in federal grants to create an improved Rapid Bus Transit System. My closest stop had buses arriving every ten minutes to take me two stops to Capital Square. After a week of ridership, I realized that if I didn't time the exit from my apartment perfectly I could be waiting up to 10 minutes for the bus. It only takes me about 15 minutes to walk to work, so this was obviously not going to stand.

Of course, I hear you thinking, you could check Google Maps / Apple Maps for realtime bus information. But! Checking involves unlocking my phone, opening google/apple maps, typing in my work address, swiping over to display public transit times, then clicking the correct bus. The process as I outlined could take at most 30s, but at minimum 15s, which is the difference, at the margin, between catching the bus or waiting for the next bus. A real-time display permanently on my apartment wall would solve the inefficiency of checking my phone.

Along with the physical revamp of the Metro bus line, Madison also updated the software rails. The metro got a new API. Requesting an API key took only an email to the city. And, the BusTime Developer API was easy to find online. The stack decisions were simple. A golang service to cron the API every minute (which is the fidelity of their estimates) and Python to drive the E-Ink screen.

Figuring out how to run the `bus` binary as a service on Pi was finicky, but successful. It's been running for over ~2 months now with only one serious crash. In my MVP implementation, I had panic'd on an HTTP network error. Shame.

I decided early that I wouldn't let perfect block good for me on this project. Function needed to beat form. As such, I haven't yet designed a 3D-printed enclosure for my display. Instead, I think I've come around to the steampunk vibe of a small computer and screen nailed to the wall.

![paterson bus display](./img/paterson-bus-display.png)

It's been fun to check out even when I'm not trying to catch my bus. Check out this reactive programming.

![reactive programming](./img/bus-late-night.png)

I've left some negative space in the display so the project can grow. I haven't decided yet what to put their. I've contemplated the weather, more information on if the bus is delayed, inspiring, or funny, quotes. I think I'll wait for a need to arise.

I realized that sometimes you just need to do the thing. Build the thing. Read the thing. I'm excited to keep hacking around with this project to see how it grows.

<!-- references -->

[waveshare]: https://www.amazon.com/dp/B07PKSZ3XK?ref_=ppx_hzsearch_conn_dt_b_fed_asin_title_1
[madison-brt]: https://captimes.com/news/government/madison-bus-rapid-transit-required-50m-in-local-money-after-grants/article_07d62476-88af-11ee-9a49-639e91866c06.html
