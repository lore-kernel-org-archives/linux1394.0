Message-ID: <41DBBAAA.7030902@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: PROGRESS...Re: robustness of nodemgr and sbp2 WRT bus resets
 (fwd)
References: <200501050429.j054TWXD011512@auster.physics.adelaide.edu.au>
In-Reply-To: <200501050429.j054TWXD011512@auster.physics.adelaide.edu.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  5 02:07:24 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
> I would be interested in
> trying out his patch since I too have an external disk based on the PL3507
> which does not work under Linux.  The sourceforge mailing list archive 
> doesn't include the attached patch, however.

It is available at MARC. First discussion of the Prolific issue:
http://marc.theaimsgroup.com/?t=110289339100001
Discussion of other problems that motivated most of Dave's
modifications: http://marc.theaimsgroup.com/?t=110289452200005
Last revision from Dave: http://marc.theaimsgroup.com/?t=110479721400003

> OOI, which kernel version is the patch actually for
> (I'm guessing 2.6.x)?

It includes a full nodemgr.c and sbp2.c for kernel 2.4.

>> I am not sure whether the Prolific workaround can be integrated as easily.
> 
> Why is integration looking difficult?  I guess one possibility is that
> the patch is for 2.6.x which won't backport easily to 2.4.x due to changes
> in the 2.6.x driver framework.

No, that is not what I meant. The Prolific portion of Dave's
modifications address difficulties to probe the config ROM by nodemgr
after the drive was plugged in. The essential modification for this
particular problem is obviously the additional reset in nodemgr's event
loop (line 1415 in Dave's nodemgr.c).

This is not a good idea to do unconditionally. It is not even clear yet
why the bus reset helps the Prolific link layer and bridge chip (or the
firmware of Dave's Prolific based device) to respond to subsequent
config ROM queries. From the point of view of coding it into the current
2.4 or 2.6 driver sources, this is actually very simple. But it cannot
be applied to the official drivers as it is because
 - every additional bus reset is more or less disruptive for all kinds
   of isochronous and asynchronous data transfers (although devices and
   software have to be prepared for such situations, of course),
 - the unconditional "force root" bit is inacceptible for bus setups
   with more than one PC, or more than one cycle master capable node,
   or more than one 1394a compliant IRM capable node, or one or more
   bus manager capable nodes.
-- 
Stefan Richter
-=====-=-=-= ---= --=-=
http://arcgraph.de/sr/



