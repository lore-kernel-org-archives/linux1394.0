From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200706010004.l5104aw4010048@turbo.physics.adelaide.edu.au>
Subject: Re: Disabing cycle master on OHCI adapters
Date: Fri, 1 Jun 2007 09:34:36 +0930 (CST)
In-Reply-To: <mailman.344543.1180625801.32383.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at May 31,
	2007 08:36:41 AM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: krh@bitplanet.net, pieterp@joow.be, Jonathan Woithe <jwoithe@localhost>

Kristian wrote:
> The algorithm for picking the root now right now is pretty simple: if a CM
> capable device is already root, then don't change that. Otherwise, make
> the local Linux node root. ... If it turns out that the cycle clock
> accuracy is not useful, we could fall back to just preferring a CM capable
> AV/C device over the local node if such a device is present on the bus.

A slight complication here is that some audio interfaces don't actually make
use of the AV/C specifications (the MOTUs for example) and therefore won't
be recognisable as an AV/C device without special attention (which seems
messy).  In other words, it might end up being rather difficult for the
kernel to decide that a given device really is an audio interface - and
hense deserves to be master capable - without putting some knowledge of
these devices into the kernel (which is probably the wrong place for that
sort of information).

Regards
  jonathan



