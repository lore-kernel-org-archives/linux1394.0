Message-ID: <44E4C2DB.6090505@s5r6.in-berlin.de>
Date: Thu, 17 Aug 2006 21:26:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire issues w/ 2.6...
References: <44DB271B.1020000@lewis.ch> <44DB6C97.5090602@s5r6.in-berlin.de>
	<44E487CE.5080301@lewis.ch>
In-Reply-To: <44E487CE.5080301@lewis.ch>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: michael@lewis.ch
Cc: linux1394-devel@lists.sourceforge.net, kylepablo@berkeley.edu

Michael W. Lewis wrote:
[...]
> I have two enclosures with Genesys Logic chips in them which worked fine
> connected to an Acer Travelmate integrated Firewire controller.
> 
> Now they are connected to a Genesys PCI card (using 2 of the 3 I/Fs) on a
> different machine running SuSE Linux 10.1, kernel 2.1.16.21-0.13.

Do you remember what kernel was installed on the Travelmate?

> When I turn on the device, one after the other (machine booted up with the
> devices unpowered), I get:
[...]

Could you provide all messages? The excerpts that you posted are 
ambiguous. Is there anything else connected, e.g. a hub?

The reconnect trouble is related to the current discussion in thread 
"Wedged firewire driver?". I plan to look for possible simple 
improvements to sbp2's reconnect routine during the coming days. I have 
some more ideas for potential improvements but I need to take care of 
some old bugs first. However, ieee1394's and sbp2's handling of 
reconnects is only one part of the story. The other one is how well the 
device's firmware is handling it.

> Q1: Turning on the devices in the reverse order causes them to get the device
> (/dev/sdb - /dev/sdc) of the other (or any free target). Shouldn't something
> in the system be trying to give the same targets to previously seen devices?

Scripts, particularly udev, can be set up to map between the GUID 
(a.k.a. EUI-64) and LUN of SBP-2 devices and names of block device files 
or symlinks to block device files or names of mountpoints. GUID and LUN 
can be read from /sys/bus/scsi/devices/${hcil-enumeration}/ieee1394_id 
or /sys/block/${block_device_name}/device/ieee1394_id or can be derived 
from the path that the symlink /sys/block/${block_device_name}/device 
links to.

> Q2: "Something" is mounting the partitions (cf. reiserfs: using flush
> barriers), even though fstab contains "noauto" for most of the /def/sdX
> devices and the hal/udev "should_mount" hints are set to false for usb and
> ieee1394 devices (but not for mmc, ide, sata, platform and pcmcia). Does
> anyone have any idea which component might be triggereing the mounts?

I don't. (I installed OpenSUSE 10.1 on a notebook not long ago but did 
not use FireWire on it yet. And I didn't install KDE or Gnome.)

> A more meaningful message (details!!) than "Error parsing configrom" might
> help ieee1394 laymen like me to get a handle on what is happening here!

It might be possible to log some more information about why the ROM 
could not be parsed (e.g. missing response or all zeros in response 
etc.). However that would still not show whether this error constitutes 
a serious failure or if it was just a normal transient error without 
consequence. It is frequently of the latter type.

> There is no reason that I can see for bus resets, nor am I aware of any.
> 
> Q3: What can I do to increase tracing and/or debugging information so that I
> can get a handle on this problem???
[...]

Logging of SCSI commands can be switched on at runtime if the kernel was 
configured for that. But this is too high-level for problems like 
reconnect failures.

More verbose logging of the 1394 drivers themselves can only be enabled 
by recompilation. Interpretation of such log data requires deeper 
knowledge of IEEE 1394 and related specs.

The 1394 subsystem's logging macros could be rewritten in order to allow 
users to activate logging at runtime similar to the SCSI subsystem. But 
AFAICS the logging messages themselves cannot be made substantially 
easier to understand.
-- 
Stefan Richter
-=====-=-==- =--- =---=
http://arcgraph.de/sr/



