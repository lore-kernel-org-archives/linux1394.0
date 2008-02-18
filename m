Message-ID: <47B9DD08.5000206@s5r6.in-berlin.de>
Date: Mon, 18 Feb 2008 20:31:20 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Device not recognized
References: <005901c84e54$20382930$60a87b90$@com>	<477D690B.8040509@s5r6.in-berlin.de>	<004801c84ed4$6dbec030$493c4090$@com>	<477E4F2F.4020804@s5r6.in-berlin.de>	<009601c84f1a$386b9de0$a942d9a0$@com>	<477EB3C5.4030004@s5r6.in-berlin.de>	<006501c8529e$3ce721f0$b6b565d0$@com>	<47852FF0.1070609@s5r6.in-berlin.de>	<002201c86f26$b4e6e3d0$1eb4ab70$@com>	<47B57A6A.8020902@s5r6.in-berlin.de>	<000f01c8720f$18430360$48c90a20$@com>	<47B968D3.7090002@s5r6.in-berlin.de>	<003d01c8723f$7bff63a0$73fe2ae0$@com>
	<47B9C141.1070108@s5r6.in-berlin.de>
	<000601c87260$41507d40$c3f177c0$@com>
In-Reply-To: <000601c87260$41507d40$c3f177c0$@com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

Ben Backx wrote:
> In /sys/bus/ieee1394/devices/0012870034000b93-0 there's a link 'driver' that
> points to the raw1394-driver.
> Rebooting the system without the device connected, loading the module and
> then connecting the device binds my driver to the device, but I'm getting
> some NULL pointer dereference, so there's some bugfixing to do there :-)
> Is there an easier way to 'override' the raw1394-driver binding to the
> device (without having to reboot)?

Untested:
# echo -n 0012870034000b93-0 > /sys/bus/ieee1394/drivers/raw1394/unbind
# echo > /sys/bus/ieee1394/drivers_probe

Or simpler:
# modprobe -r raw1394
# modprobe your_own_driver

You can also add the line
blacklist raw1394
to /etc/modprobe.conf or /etc/modprobe.d/arbitrary_file_of_your_choice
in order to prevent auto-loading of raw1394 when the device is
discovered on the bus.

None of this is acceptable for deployment of course.

I'm going to check now what happens if I kill the .id_table members of
dv1394, raw1394, and video1394 which don't have .probe hooks, hence
don't need to match any device IDs.  They just need the IDs to get
suitable module aliases for autoloading.  (See "modinfo raw1394" for the
aliases which the build system compiled into raw1394.ko.)
-- 
Stefan Richter
-=====-==--- --=- =--=-
http://arcgraph.de/sr/



