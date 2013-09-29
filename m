Date: Sun, 29 Sep 2013 16:03:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libraw1394 and juju stack
Message-ID: <20130929160357.403b24b5@stein>
In-Reply-To: <20130929155052.4ff53b24@stein>
References: <20130926153633.GA56496@mactelhm.local>
	<20130929155052.4ff53b24@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Osguthorpe <david.osguthorpe@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sep 29 Stefan Richter wrote:
> On Sep 26 David Osguthorpe wrote:
> > Im having a problem with a libraw1394 program after reboot - it does not find my cable box
> > - after performing a manual firewire cable unplug and plug in it works.
> > 
> > This is part of a MythTV setup - the firewire channel changer is an old program I found
> > on the MythTV sites (sa3250ch.c) updated for new devices and compiled (Im running ubuntu quantal).
> 
> Is it this code?
> http://www.mythtv.org/wiki/Sa3250ch
> 
> The code which I am currently seeing there (last edit: 11 December 2010) is
> deficient in at least two respects:
> 
>   - It only ever looks at the bus with number 0 (in libraw1394
>     terminology, "port" 0).
> 
>     The correct thing to do would to have an outer loop over all
>     buses, for example like the outermost loop in testlibraw.c::main():
>     http://git.kernel.org/cgit/libs/ieee1394/libraw1394.git/tree/tools/testlibraw.c
> 
>   - When it loops over the nodes of bus 0, it starts at physical ID 0,
>     looks at the Configuration ROM of the current node, does its work as
>     soon as it finds a known vendor ID and model ID, otherwise increments
>     the physical ID and repeats.  So far so good.
>     However, it gives up and exits with exit code 1 as soon as the
>     Configuration ROM of a node is not accessible, i.e. it then ignores
>     all the rest of possibly existing nodes on that bus.
> 
>     The correct thing to do would be to silently skip any node whose
>     Configuration ROM could not be obtained (for which there are several
>     perfectly normal conditions), and to try the next node until the total
>     number of nodes on the bus is reached.

In contrast, the current code at http://www.mythtv.org/wiki/6200ch (last
edit: 8 November 2012) partially avoids these two problems:
  - It lets the user specify at the command line which libraw1394 "port"
    number to use.  (Very awkward compared to just looking at all buses,
    but it certainly works.)
  - It ignores Config ROM access errors and proceeds to the next node if
    the user specified a GUID at the command line.  (If the user did not
    do so, then 6200ch wrongly errors out like sa3250ch does if a node
    with lower physical ID is inaccessible.)
-- 
Stefan Richter
-=====-===-= =--= ===-=
http://arcgraph.de/sr/



