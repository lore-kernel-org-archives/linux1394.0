From: Ben Collins <bcollins@debian.org>
Subject: Re: 1394 ipod: transmit packet size 8 is too big
Message-ID: <20040302215512.GZ1078@phunnypharm.org>
References: <1078261021.6045.8.camel@stevek.sncorp.intranet.com> <200403022114.i22LE3oV006357@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200403022114.i22LE3oV006357@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 14:15:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: kinnebergsteve@acmsystems.com, linux1394-devel@lists.sourceforge.net

On Tue, Mar 02, 2004 at 10:16:37PM +0100, Stefan Richter wrote:
> On  2 Mar, Steve Kinneberg wrote:
> > On Tue, 2004-03-02 at 11:55, Stefan Richter wrote:
> >> Instead of overwriting max_packet with a fixed value, this patch
> >> merely changes the order of OHCI register reads and writes. Maybe
> >> the VT6306 r46 and the Linux driver don't agree on a certain
> >> sentence in the OHCI specification.
> > 
> > Stefan,
> > Can you identify which part of the OHCI spec you think is in
> > contention?  
> 
> Both the OHCI 1.0 and 1.1 spec say:
> "max_rec [...] IEEE 1394 bus management field. Hardware shall
> initialize max_rec to the maximum value supported by the
> implementation which shall be 512 or greater. Software may change
> max_rec, however this field shall be valid at any time the
> HCControl.linkEnable bit is set to 1."
> 
> The last sentence certainly refers to changes to the field by
> software. Though maybe the chip in question initializes the
> max_rec only after the link was enabled by register write. Sounds
> stupid, but who knows?

Definitely worth a shot.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



