Subject: Re: bandwidth (de-)allocation in driver ?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47585204.2040002@s5r6.in-berlin.de>
References: <20071206112820.GA15057@ingate.macqel>
	<1196960109.28500.18.camel@pisces.mit.edu>
	<475841BB.3040201@s5r6.in-berlin.de>
	<1196968331.18606.23.camel@aries.csail.mit.edu>
	<47585204.2040002@s5r6.in-berlin.de>
Date: Thu, 06 Dec 2007 15:19:25 -0500
Message-Id: <1196972365.19630.2.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

On Thu, 2007-12-06 at 20:48 +0100, Stefan Richter wrote:
> David Moore wrote:
> > On Thu, 2007-12-06 at 19:38 +0100, Stefan Richter wrote:
> >> There is nowhere a rule that the same
> >> process which allocated an isochronous resource is also the one which
> >> will/ has to de-allocate it.  But it is of course by far the most common
> >> case and could therefore be supported by a dedicated API.
> > 
> > Yes, I should have been more clear:  We should allow both cases with the
> > API.  We can just provide a flag for the app to indicate whether
> > automatic de-allocation should be attempted for this particular
> > allocation.
> 
> If the app really doesn't want the automatic deallocation, it could do
> it the plain way by accessing the IRM registers on its own.
> 

Accessing the IRM directly is currently difficult in Juju because of
permissions.  For example, the IRM might be /dev/fw0 which may be
writable only by root.  An IIDC camera might be /dev/fw1 and the user
might have permissions to it (I think Fedora does it this way now).  We
want to allow IRM allocation by the user on behalf of /dev/fw1 even
if /dev/fw0 can only be opened by root.

-David




