From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030226221244.A23412@morpheus>
References: <OF1C36CDA2.E3D4C7BA-ONC1256CDA.00037666@guardianit.se> <20030226200739.B23153@morpheus> <1046310796.1781.9.camel@Godzilla>
Mime-Version: 1.0
In-Reply-To: <1046310796.1781.9.camel@Godzilla>; from markknecht@attbi.com on Wed, Feb 26, 2003 at 05:53:15PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 19:14:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Mark Knecht (markknecht@attbi.com) wrote:
> I think this is mostly correct, but misses the point that there may be a
> bus reset that stops a given packets from being transmitted until they
> are potentially late. (Depending on how much buffering you are using.)
> The DV enabled links from TI have the ability to remove packet from the
> transmit queues if the presentation time has passed. 

My attitude towards bus resets has been "all bets are off". i.e. if a
bus reset happens, the data stream is interrupted, so treat it like an
error case. 

This is mostly because in my applications I cannot tolerate any
dropped packets, so if a bus reset occurs I must re-start everything
from the beginning.

Of course, there are applications that need to handle bus resets more
gracefully. This is something I need to work on with rawiso.
Currently, if a bus reset happens during transmission, the only thing
you can do is iso_stop() and iso_start() again. I know the IEC 61883
spec describes how to recover successfully from a bus reset, I just
haven't implemented it yet.

Regards,
Dan




