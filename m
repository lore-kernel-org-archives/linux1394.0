Date: Sun, 29 Sep 2013 15:50:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libraw1394 and juju stack
Message-ID: <20130929155052.4ff53b24@stein>
In-Reply-To: <20130926153633.GA56496@mactelhm.local>
References: <20130926153633.GA56496@mactelhm.local>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Osguthorpe <david.osguthorpe@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sep 26 David Osguthorpe wrote:
> Im having a problem with a libraw1394 program after reboot - it does not find my cable box
> - after performing a manual firewire cable unplug and plug in it works.
> 
> This is part of a MythTV setup - the firewire channel changer is an old program I found
> on the MythTV sites (sa3250ch.c) updated for new devices and compiled (Im running ubuntu quantal).

Is it this code?
http://www.mythtv.org/wiki/Sa3250ch

The code which I am currently seeing there (last edit: 11 December 2010) is
deficient in at least two respects:

  - It only ever looks at the bus with number 0 (in libraw1394
    terminology, "port" 0).

    The correct thing to do would to have an outer loop over all
    buses, for example like the outermost loop in testlibraw.c::main():
    http://git.kernel.org/cgit/libs/ieee1394/libraw1394.git/tree/tools/testlibraw.c

  - When it loops over the nodes of bus 0, it starts at physical ID 0,
    looks at the Configuration ROM of the current node, does its work as
    soon as it finds a known vendor ID and model ID, otherwise increments
    the physical ID and repeats.  So far so good.
    However, it gives up and exits with exit code 1 as soon as the
    Configuration ROM of a node is not accessible, i.e. it then ignores
    all the rest of possibly existing nodes on that bus.

    The correct thing to do would be to silently skip any node whose
    Configuration ROM could not be obtained (for which there are several
    perfectly normal conditions), and to try the next node until the total
    number of nodes on the bus is reached.

One among such perfectly normal conditions (which lead to node i's
Configuration ROM being inaccessible while node i+1's Configuration ROM
actually might be accessible) did not exist with the raw1394 kernel
interface but was introduced with the firewire-cdev kernel interface:
The single global /dev/raw1394 file was replaced by per-node /dev/fw* files
which can have different access permissions.

> It works fine after a manual plugout/plugin but straight after a reboot it cannot find the  cable box.
> 
> Ive understood that the firewire stack was updated to JuJu sometime ago - and under the devices
> I can see /dev/fw0, fw1 and fw2 - and using the jujuutils lsfirewire I can see that /dev/fw1
> is the cable box straight after reboot (no manual plugging).
> 
> Also using firewire-request from jujuutils I can send commands to the cable box straight after
> reboot.
> 
> Ive tried a lot of googling around this - and found some code in gstreamer which scanned the
> firewire bus similar to how the channel changer did it but seemed to do it more comprehensively
> I updated the sa3205ch.c code to do this but still did not find the remote cable box - it only
> finds the local firewire nodes.
> 
> The program starts with raw1394_new_handle() and uses raw1394_get_nodecount() to scan for nodes
> - in addition to scanning ports with raw1394_get_port_info().
> 
> Does anybody have an idea what the issue is?
> 
> Is there some additional function to search for remote nodes?

Did you already implement both two fixes which I described?

Once you work this all out, it would be good if you feed all necessary
fixes back to the upstream code at mythtv.org.
-- 
Stefan Richter
-=====-===-= =--= ===-=
http://arcgraph.de/sr/



