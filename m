From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Packet per buffer mode
Message-ID: <20030219194523.A2657@morpheus>
References: <1042115885.1750.10.camel@jeckle> <20030115104811.A16468@morpheus> <1045611851.3828.222.camel@stevek> <20030218213357.A19258@morpheus> <1045678213.3828.242.camel@stevek> <m3d6lokn9y.fsf@lugabout.jhcloos.org>
Mime-Version: 1.0
In-Reply-To: <m3d6lokn9y.fsf@lugabout.jhcloos.org>; from cloos@jhcloos.com on Wed, Feb 19, 2003 at 03:50:49PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 19 16:46:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "James H. Cloos Jr." <cloos@jhcloos.com>
Cc: linux1394-devel@lists.sourceforge.net

* James H. Cloos Jr. (cloos@jhcloos.com) wrote:
> Do the products that (will be) support(ing) 1394a connections
> between hdtv devices send the video uncompressed?  If so, that can
> max out even S3200.

Dan Dennedy and I have been working with consumer HDTV equipment (HD
cable tuners and DVHS decks). The 1394 data stream is compressed
(MPEG-2 at ~20 megabits/sec), in fact it's just a packetization of the
standard ATSC broadcast data format. The standard is IEC 61883-4.

There is also a standard for DV-style MJPEG-compressed video at HD
resolution (IEC 61883-3), but nobody really supports it. (Panasonic
and Apple have been talking about transmitting DVCPRO HD over 1394 for
editing on Apple hardware, which might make use of this standard).

Uncompressed HDTV would be awesome to have of course :). But I fear it
will not be standardized on 1394 because video vendors have a vested
interest in preserving a separate market for high-dollar "professional"
equipment (which is all based on SDI and HD-SDI). A 1394 standard that
could replace SDI would be very threatening to them.

Of course there is nothing preventing you from shoveling 120MB/sec
that happens to be HD video over 1394, if you are building your own
equipment.

Dan



