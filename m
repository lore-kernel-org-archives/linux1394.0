From: "Ben Backx" <ben@bbackx.com>
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>	<004801c84ed4$6dbec030$493c4090$@com>	<477E4F2F.4020804@s5r6.in-berlin.de>	<009601c84f1a$386b9de0$a942d9a0$@com>	<477EB3C5.4030004@s5r6.in-berlin.de>	<006501c8529e$3ce721f0$b6b565d0$@com>	<47852FF0.1070609@s5r6.in-berlin.de>	<002201c86f26$b4e6e3d0$1eb4ab70$@com>	<47B57A6A.8020902@s5r6.in-berlin.de>	<000f01c8720f$18430360$48c90a20$@com>	<47B968D3.7090002@s5r6.in-berlin.de>	<003d01c8723f$7bff63a0$73fe2ae0$@com>
	<47B9C141.1070108@s5r6.in-berlin.de>
In-Reply-To: <47B9C141.1070108@s5r6.in-berlin.de>
Subject: RE: Device not recognized
Date: Mon, 18 Feb 2008 19:58:28 +0100
Message-ID: <000601c87260$41507d40$c3f177c0$@com>
MIME-Version: 1.0
Content-Language: en-gb
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

> Should be fine.  00a02d is by the way the OUI of the 1394 Trade
> Association, hence it could be that this device actually implements a
> standard protocol.
> 
> Which means that perhaps already one of the other ieee1394 highlevel
> drivers is being bound to the device before the bus match function
> looks
> at your driver.

In /sys/bus/ieee1394/devices/0012870034000b93-0 there's a link 'driver' that
points to the raw1394-driver.
Rebooting the system without the device connected, loading the module and
then connecting the device binds my driver to the device, but I'm getting
some NULL pointer dereference, so there's some bugfixing to do there :-)
Is there an easier way to 'override' the raw1394-driver binding to the
device (without having to reboot)?

In any case: Thank you so very much for all the help so far, it's really a
giant help for me.


Gr,
Ben




