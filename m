Message-ID: <47B9BFA7.8020706@s5r6.in-berlin.de>
Date: Mon, 18 Feb 2008 18:25:59 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-sbp2: add blacklist and whitelist support
References: <20080213223508.GA16521@redhat.com>
	<47B6201B.10208@s5r6.in-berlin.de>
In-Reply-To: <47B6201B.10208@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

> Jay Fenlason wrote:
>> I have several systems connected to the same firewire hub, which also
>> has my iSight, hard disks, scanner, etc plugged into it.  When I load
>> the firewire-sbp2 module on multiple systems (or, more often, it gets
>> autoloaded when I'm not paying attention), the systems fight over
>> which one should be logged in to the scanner and disks.  Currently
>> there's no way to tell the sbp2 module to not touch certain devices
>> because they are being used by other systems on the same FireWire bus.

Actually it is already possible to do this.

There are the "drivers_autoprobe" and "drivers_probe" attributes in
/sys/bus/${bus_type_name}/.  By writing 0 into the former you disable
automatic binding of devices.  By writing ${bus_id} into drivers_probe
you trigger driver matching and probing for a single device.

The latter is for example:
# echo -n fw1.0 > /sys/bus/firewire/drivers_probe
Or
# printf fw1.0 > /sys/bus/firewire/drivers_probe

That is surely less comfortable than your blacklist and whitelist, but
you could make it almost as comfortable by writing a userspace helper
which accomplishes that.  The loss of comfort would be that
  - your helper needs to be run whenever a new firewire device is
    called (should be easily possible as an udev script),
  - you can disable and enable drivers_autoprobe only globally for all
    drivers of a bus type.  I.e. if there was someday an IP over 1394
    driver for firewire, you had to extend your helper to trigger the
    probe for all IP over 1394 capable nodes.

Still, I am tempted to recommend you to implement it via this mechanism
rather than as a feature in fw-sbp2.

BTW, there are also
/sys/bus/${bus_type_name}/drivers/${driver_name}/{bind,unbind} which you
can write a bus_id into in order to establish and pull down the bond
between a driver and a device.
-- 
Stefan Richter
-=====-==--- --=- =--=-
http://arcgraph.de/sr/



