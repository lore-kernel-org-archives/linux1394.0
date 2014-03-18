Date: Tue, 18 Mar 2014 14:37:03 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Generating bus-reset by kernel module in the other subsystem
Message-ID: <20140318143703.20e6ca15@stein>
In-Reply-To: <89d82d32-87b4-418f-8d93-64821939270c@email.android.com>
References: <5326B651.4070309@sakamocchi.jp> <20140317150049.746e82e1@stein>
	<53279837.9000100@sakamocchi.jp>
	<89d82d32-87b4-418f-8d93-64821939270c@email.android.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 18 Clemens Ladisch wrote:
> Takashi Sakamoto wrote:
> >> Does this bus reset, which unjams the device, also cause a change of
> >> bus topology?  In other words, is the root node after the reset
> >> different from the one before the reset?
> >
> >I don't know exactly. Could I request you to show the way to check it?

One easy way would be to start firecontrol
(http://firecontrol.sourceforge.net/) as root user, and just let it sit
there all the time.  Then connect/ switch on the audio device and let your
driver do what it is meant to do.  Firecontrol will monitor the bus for
resets and report generation number, number of nodes on the bus, and local
node ID after each bus reset, like this:

    bus reset occurred.
    new generation number: 6, 2 nodes on the bus, local ID: 1

Another way would be to start gscanbus (packaged by many distributions,
run it as root user) and watch its graphical representation of the bus. 
While this shows you more about the bus topology than firecontrol's bus
reset messages do, gscanbus doesn't give you a record of resets like
firecontrol does.

Third, you can simply run
# echo 2 > /sys/module/firewire_ohci/parameters/debug
# tail -f /var/log/messages
which will give you a record of all selfID-complete events, like this:

    Mar 18 14:06:19 stein kernel: [337501.646922] firewire_ohci 0000:0b:00.0: 2 selfIDs, generation 6, local node ID ffc1
    Mar 18 14:06:19 stein kernel: [337501.646979] firewire_ohci 0000:0b:00.0: selfID 0: 80458490, phy 0 [p-.] S400 gc=5 -3W L
    Mar 18 14:06:19 stein kernel: [337501.646999] firewire_ohci 0000:0b:00.0: selfID 0: 8145cc76, phy 1 [-c-] beta gc=5 -3W Lci

This gives you a much more complete picture than firecontrol does.
In this example, "80458490" is the hex dump of the selfID packet of a
remote node and "8145cc76" of the local node (without the inverted second
quadlet).  Each packet is further parsed:  Physical ID, port status
(p = connected to parent node, c = connected to child node,
- = inactive, . = not implemented), alpha speed code or beta ports,
arbitration gap count, bus power provider or consumer class, L = link
active, c = contender for IRM role, i = initiated this bus reset.

> The root node is node 0; the order in the output of lsfirewirephy would change.

Actually the root node is the one with the highest physical ID.
(And somewhat related, the IRM is the node with highest physical ID out
of those nodes which are IRM contenders.)
-- 
Stefan Richter
-=====-====- --== =--=-
http://arcgraph.de/sr/



