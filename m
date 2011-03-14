Date: Mon, 14 Mar 2011 14:33:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: core: increase default SPLIT_TIMEOUT value
Message-ID: <20110314143301.4400b0c8@stein>
In-Reply-To: <4D7DCD4A.1030203@ladisch.de>
References: <4D74B19B.4030707@ladisch.de> <20110312195656.5609c16d@stein>
	<4D7DCD4A.1030203@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mar 14 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > Hmm, Windows XP SP3 and Mac OS X 10.4.11 both do not allow to read
> > Split_Timeout_Hi or _Lo.
> > 
> > Clemens, do you have more details on which OSs do use 2 seconds timeout?
> 
> Definitely Windows.  The explicit mentioning of this in the description
> above might indicate that OS X uses a different value.

OK.

> > Still, there are alternatives.
> >   - firewire-sbp2 ignores 1394 transaction timeouts and relies on SCSI
> >     transaction timeout instead.
> 
> This is not possible if there isn't another protocol framework on top.

Sure, this is at most applicable to protocols which bring their own
transactions, like SBP-2/3, FCP, and TCP.

> >   - FFADO sets the local node's Split_Timeout (if it was granted
> >     permission to access the local node).
> > An in-kernel BeBoB or DICE driver could do something along those lines too.
> 
> The Split_Timeout register is global, so this patch _does_ something
> along these lines.  :-)  The only difference is that with my patch, the
> behaviour for _other_ devices does not change just because some audio
> driver has been loaded.

Right, deviating from 1394 consistently is better than deviating
inconsistently. :-)  And if firmware writers basically expect large
transaction timeouts because that's what they get with Windows, then we
should put this into our core indeed.

> Furthermore, these response delay bugs seem to be quite common, so this
> patch is likely to reduce problems with other, unknown devices.

It has been said that some IIDC cameras also send responses after timeout
at certain operations, but it seems uncommon enough that libdc1394 does
not work around it yet.  (Or does it?)

So, if nobody objects, I'll push it for 2.6.39(-rc1).  Thanks for the
additional explanation,
-- 
Stefan Richter
-=====-==-== --== -===-
http://arcgraph.de/sr/



