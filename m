From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
Message-ID: <20040307081113.A20437@morpheus>
References: <20040301041558.GJ1078@phunnypharm.org> <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org> <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org> <404A1C27.6060401@bitplanet.net> <1078633886.2625.62.camel@kino.dennedy.org> <404B1458.8070807@bitplanet.net>
Mime-Version: 1.0
In-Reply-To: <404B1458.8070807@bitplanet.net>; from krh@bitplanet.net on Sun, Mar 07, 2004 at 01:23:52PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  7 05:28:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian H?gsberg <krh@bitplanet.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> The packetizer is initialized with rate (data blocks per second), dbs 
> and syt_interval.  For PAL dv, where you have 25fps and 300 packets per 
> frame you get rate = 25 * 300, dbs = 120 and syt_interval = 300 (only 
> the first packet is timestamped).

Only thing I would watch out for is having a non-integral number of
packets per second. You are of course aware of this with the
numerator/denominator algorithm in AMDTP. I recommend having a generic
numerator/denominator packet generator for all IEC 61883 sources. 

DV is simple. MPEG-2 is a little harder because the packet
transmission rate can vary over time. The decision of how much MPEG-2
data to transmit each iso cycle depends on timestamps within the
MPEG-2 data stream. (consult the mpeg1394 code I posted to this list
last year for details)

I like to think of isochronous transmission being a "pull" process
where the library says to your application, "give me the next XXX
packets to be transmitted (or 'here are the next XXX packets
received')." The iso callbacks in raw1394 say "give me the next XXX
iso packets." I see the role of iec61883 as a "filter" between raw1394
and the application, so that instead of getting requests for iso
packets, your application gets requests for DV blocks or AMDTP samples
or MPEG-2 TS packets. (however it has become apparent from our
experience with DV that it is desirable to also offer a manual
queueing method, where the application can proactively fill a buffer
which the 1394 system drains, in addition to a "pull" callback)

> I did mean to release this under LGPL, but the autotools defaulted to 
> GPL2.  I can agree to GPL, but I too prefer LGPL.

You may use all of the code I have contributed here as either LGPL or
GPL.

Regards,
Dan



