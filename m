From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: raw1394 dropping packets without notice
Message-ID: <20030707114658.A7538@morpheus>
References: <edr8gv46tbr7qphu4fioib5snj43f8au3a@4ax.com> <20030703234431.A1851@morpheus> <migigv48dv8fof8nab8u8jkgmjemherars@4ax.com>
Mime-Version: 1.0
In-Reply-To: <migigv48dv8fof8nab8u8jkgmjemherars@4ax.com>; from brn@iis.fhg.de on Mon, Jul 07, 2003 at 12:29:55PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul  7 08:52:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Brunner <brn@iis.fhg.de>
Cc: linux1394-devel@lists.sourceforge.net

* Bernhard Brunner (brn@iis.fhg.de) wrote:
> So what I suspect is that after the buffer is full, no further
> interrupts are generated and therefore no overflows show up.  Is
> this intended behaviour?

Not really... The overflow should show up as soon as you release some
space in the buffer, which will re-start the DMA engine.

> >Are you sure? All ISO speeds operate at 8000 packets/sec. 1/2 second
> >corresponds to a buffer of 4000 packets.
> Hmm, that's a point. 
> I calculated the number of buffers by dividing the expected bitrate
> (12 MBps) by the size of one received packet packet (512 bytes). So I
> would even need about 12000 buffers. However with this packet size a
> data rate of 12 MBps should not possible by 1394 standard. So the
> sending device seems to operate out of spec and produce even more than
> one packet per cycle (because I can really see a data rate of 12
> MBps). 
> How is this possible at all?
> Could that even be the reason for the performance problem on the
> receiving side?   

This is strange. Perhaps the sending device transmits one packet on
some cycles and no packets on others? Do you have any control over the
sending device, or is it manufactured elsewhere?

The most common way to use isochronous 1394 is to send exactly one
packet per cycle. The packet should always contain a header, but it
doesn't need to contain any data payload. This way you can detect
overflows immediately because there is one packet per cycle, and you
can send more or less data with each packet to achieve the proper bit
rate.

Regards,
Dan




