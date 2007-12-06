Subject: Re: bandwidth (de-)allocation in driver ?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47586723.4090204@s5r6.in-berlin.de>
References: <20071206112820.GA15057@ingate.macqel>
	<1196960109.28500.18.camel@pisces.mit.edu>
	<475841BB.3040201@s5r6.in-berlin.de>
	<1196968331.18606.23.camel@aries.csail.mit.edu>
	<47585204.2040002@s5r6.in-berlin.de>
	<1196972365.19630.2.camel@aries.csail.mit.edu>
	<47585BF2.9060608@s5r6.in-berlin.de>
	<47585D1A.8080306@s5r6.in-berlin.de>
	<1196975140.19630.5.camel@aries.csail.mit.edu>
	<47586723.4090204@s5r6.in-berlin.de>
Date: Thu, 06 Dec 2007 17:04:09 -0500
Message-Id: <1196978649.19630.18.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

On Thu, 2007-12-06 at 22:18 +0100, Stefan Richter wrote:
> David Moore wrote:
> > On Thu, 2007-12-06 at 21:35 +0100, Stefan Richter wrote:
> >> We are allowed to stream to channels or listen to channels via /dev/fw1.
> >> Shouldn't we then also be allowed to do transactions to IRM/BM registers
> >> via /dev/fw1?
> > 
> > Yes.  I think that requires new ioctls though right?
> 
> I think it requires some checks in the driver.  (If a transaction to the
> IRM's/BM's/local node ID is attempted, check request code and address
> range, let it through if it's a white-listed request.)  Perhaps a tweak
> to libraw1394's juju backend is needed too.

Currently, fw_cdev_send_request doesn't have any way of specifying a
node id that I can see.  It just assumes you want the node id of the
currently open device.

I suppose you could specify new semantics: If the upper 16-bits of the
offset are set, use that as the node id instead.  However, that would
violate the permissions model that juju was created to solve in the
first place.

Kristian probably has an opinion on this.  Kristian?

-David




