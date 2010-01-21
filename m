Message-ID: <4B585958.1050008@s5r6.in-berlin.de>
Date: Thu, 21 Jan 2010 14:40:40 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: /dev/fw major not constant
References: <18716909.207531264078670713.JavaMail.www@wsfrf1112>
In-Reply-To: <18716909.207531264078670713.JavaMail.www@wsfrf1112>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: paul.chavent@fnac.net
Cc: linux1394-devel@lists.sourceforge.net, Peter Stuge <peter@stuge.se>

paul.chavent@fnac.net wrote:
>> Maybe mdev will suit you. I think it's a good idea to handle some
>> things dynamically. I don't know if you need to, for the fw stack.
> 
> mdev don't create fw* devs. It seems to look in /sys/class for
> creating the devices. I'am not sure, but i don't find any firewire
> related stuf in it (but i have a /sys/bus/firewire/devices/fw*).
> 
> I will ask to the busybox list, and look in the kernel source for
> the class of these devices.

There are no class devices for FireWire nodes.  You can find them in
sysfs either by looking into the respective bus subdirectory, or by
looking up the PCI devices which are driven by firewire-ohci --- their
children are FireWire nodes.

(The children of FireWire node devices are FireWire unit devices, for
example SBP-2 units or IIDC units etc.)

To answer your initial question:  The major device number is dynamically
allocated.  This happens in drivers/firewire/core-transaction.c in
fw_core_init().  (These dynamic major and minor device numbers are of
course visible to userland in the uevents which are generated for
FireWire node devices and in sysfs at places like
/sys/bus/firewire/devices/fw*/dev and
/sys/bus/firewire/devices/fw*/uevent.)  If you don't mind maintaining a
local kernel patch, you could simply replace the dynamic allocation in
fw_core_init() by a static major number of your choice.  Of course then
it is up to you to avoid conflicts with major numbers of other subsystems.

However, you could ask around at linux-embedded@vger.kernel.org or/and
linux-hotplug@vger.kernel.org what other developers of embedded systems
do in such cases.
-- 
Stefan Richter
-=====-==-=- ---= =-=-=
http://arcgraph.de/sr/



