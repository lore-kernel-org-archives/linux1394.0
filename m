Message-ID: <45197F10.2050808@s5r6.in-berlin.de>
Date: Tue, 26 Sep 2006 21:27:12 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: video1394/raw1394 flakiness
References: <20060926112051.R314@sgi.com>
In-Reply-To: <20060926112051.R314@sgi.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brent Casavant <bcasavan@sgi.com>
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel@lists.sourceforge.net, coriander-devel@lists.sourceforge.net

Brent Casavant wrote:
...
> I've recently been attempting to get an iRez StealthFire camera
> working

(640 x 480 x 24 / 8) bytes/frame x 30 frames/s x 125e-6 s/cycle = 3456
bytes/cycle. This is still within the limits of the spec (4096 bytes
payload per isochronous packet at S400, one packet per cycle and
channel) and of the ohci1394 driver (packets, including headers, can
currently not exceed PAGE_SIZE).

...
> If I don't follow the above recipe, coriander and libdc report
> that they cannot allocate the necessary ISO bandwidth,

Either they miscalculate the bandwidth requirement or they did not
release bandwidth they allocated earlier. But I don't know if this is
the main issue, or indeed any issue at all. (It is possible to consume
arbitrarily more bandwidth than is allocated. It's just not possible to
consume more bandwidth than the bus provides.)

...
> I did, at one point, add the "ieee1394: support for slow links or
> slow 1394b phy ports" patch
...
> however this had no perceptible effect.

The patch (released in Linux 2.6.18) affects only asynchronous
transactions and is only necessary if the link layer chip's speed is
lower than the PHY chip's speed on the same node or if a 1394b-to-1394b
connection is operating at less than S800. So it is indeed not relevant
to your setup.
-- 
Stefan Richter
-=====-=-==- =--= ==-=-
http://arcgraph.de/sr/



