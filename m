Message-ID: <4732361C.4040501@s5r6.in-berlin.de>
Date: Wed, 07 Nov 2007 23:03:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] add parameter to quiet error on device removal
References: <20071106210818.GB30452@redhat.com>
	<4730E685.4010208@s5r6.in-berlin.de>
In-Reply-To: <4730E685.4010208@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

PS,
I wrote:
> We could actually suppress this error always if it was an
> SBP2_LOGOUT_REQUEST.  I see no need to add a module parameter for this.

Would you resend the patch without the parameter?  I'd like to keep
these things minimal.  The old ieee1394 stack for example has a number
of module parameters which really shouldn't be there; they are there as
workarounds for long-standing bugs or design issues.

> Furthermore, at least on my test systems I already get the message
> before the one you are deactivating, i.e. "orb reply timed out,
> rcode=0x11".  Could it be that you tested with a disk which has a "soft
> power-off" function?

Or maybe it's because I test on a different patchlevel.  I could retest
on an older version but I'm caught up in other things again.  (Also, I
will be on a longer travel soon, therefore my response times will increase.)
-- 
Stefan Richter
-=====-=-=== =-== ---=-
http://arcgraph.de/sr/



