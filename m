Message-Id: <200406212030.i5LKUdhv001246@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: HDD-337 COMBO
In-Reply-To: <1087368659.9231.6.camel@ferreol-1-82-66-171-150>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 21 13:31:02 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: vincent_bachelier@yahoo.fr
Cc: linux1394-devel@lists.sourceforge.net

On 16 Jun, Bachelier Vincent wrote:
> How can I do for autoactivate serialized mode when I load sbp2 with
> precising this options (think about SUSE with HotPlug ... I don't know
> how to setup parameter about it)
> And I have an other SBP2 drivers (Plextor DVD Writer) and if I use
> serialized I think this hardware doesn't work at well as they do ...

The serialization option is global, i.e. you cannot use the hdd
serialized and the dvd-r de-serialized together. If you use only
one of the devices, you could hack the /etc/hotplug/ieee1394.agent
to 1. conditionally include the serialization parameter and 2.
to unload sbp2 on device disconnection.

The easiest way however would be to add "options sbp2
sbp2_serialize_io=1" to /etc/modules.conf or "options sbp2
serialize_io=1" to /etc/modprobe.conf. Or edit the default in
sbp2.c and recompile the kernel modules. I doubt there would be any
practical disadvantage in the dvd-r operation.
-- 
Stefan Richter
-=====-=-=-- -==- =-=-=
http://arcgraph.de/sr/




