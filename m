From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: raw1394 dropping packets without notice
Message-ID: <20030709115413.B12755@morpheus>
References: <edr8gv46tbr7qphu4fioib5snj43f8au3a@4ax.com> <20030703234431.A1851@morpheus> <migigv48dv8fof8nab8u8jkgmjemherars@4ax.com> <20030707114658.A7538@morpheus> <g8lngvorhnmqbo3cugihfqsrc3keboi1gf@4ax.com>
Mime-Version: 1.0
In-Reply-To: <g8lngvorhnmqbo3cugihfqsrc3keboi1gf@4ax.com>; from brn@iis.fhg.de on Wed, Jul 09, 2003 at 11:38:45AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  9 08:55:29 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bernhard Brunner <brn@iis.fhg.de>
Cc: linux1394-devel@lists.sourceforge.net

> Intrigued by the post of Alex, I changed my code to use buffer_fill
> mode instead of packet_per_buffer and the situation changed
> dramatically. Now my counter work as expected, I see dropped packets
> within the handler and -strangest of all- the CPU load goes down from
> 80% to about 15%. 

This is probably because buffer_fill mode uses a larger batch size, so
there are fewer user/kernel transitions. I am currently working on a
way to use packet_per_buffer mode with a larger batch size.

> developers. I've looked at the cycle count for each packet and it
> obviously sends three packets within the same cycle. 

This is very strange - I'm not sure this is even allowed by the 1394
spec. Rawiso is definitely not designed to handle more than one packet
per cycle per channel. If it works, great, but keep in mind I've never
tested something like this. There could be assumptions in the code
about one packet per cycle...

Regards,
Dan



