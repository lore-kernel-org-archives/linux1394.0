Message-ID: <43935E05.6060506@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: write broadcast_channel only to select nodes
 (fixes device recognition)
References: <200512041238.jB4CbxFV032049@einhorn.in-berlin.de> <20051204172033.GA3188@localhost>
In-Reply-To: <20051204172033.GA3188@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec  4 13:23:28 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wolfgang Pfeiffer <roto@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net, Kurt Konolige <konolige@AI.SRI.COM>, Jody McIntyre <scjody@modernduck.com>, Andrew Morton <akpm@osdl.org>

On 12/4/2005 6:20 PM, Wolfgang Pfeiffer wrote:
> I patched nodemgr.c, installed the new resulting modules, and
> everything seems being fine here ... :) 
> 
> I even shut down the machine completely, waited about 2 minutes,
> rebooted, switched on the Firewire disk, and TA-TA, TA-TA, the disk
> was automounted by Gnome when I logged into the latter .. IIRC.

Good. Thanks for all your help with this.

> So let's hope it also works for those devices that were happy with the
> previous solution as shipped with 2.6.14[x?], that didn't work here that
> well ... :)

Yes, these devices will continue to work because what they needed is
still in place. (I.e. issue the IRM-triggered bus reset --- if one is
necessary --- before ROM reading instead of halfways in between.)

> BTW, Stefan, just out of curiosity: Your SmartDisk VST FWCDRW-V8: does
> it work with the new nodemgr.c?

It does. Works like a charm now.

I also tested with a Powerbook running OS X attached to the Linux box to
make sure that Linux still writes BROADCAST_CHANNEL to nodes to which it
is supposed to publish it.
-- 
Stefan Richter
-=====-=-=-= ==-- --=--
http://arcgraph.de/sr/



