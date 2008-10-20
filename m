Date: Mon, 20 Oct 2008 16:19:25 +0200
Subject: Re: [patch] static analysis of libraw1394
Message-ID: <20081020141925.GM2784@ltw.loris.tv>
References: <20080930210532.GA13543@hovland.org>
	<tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
From: adi@drcomp.erfurt.thur.de (Adrian Knoth)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, Erik Hovland <erik@hovland.org>

On Sat, Oct 18, 2008 at 01:19:21AM +0200, Stefan Richter wrote:

> > I ran libraw1394 from the git repo through prevent. It turned up a few
> > issues.
> > The patches to highlight (and fix) these issues are attached to
> Looks good to me overall, thanks.  I will reply with all of your seven

I just want to ACK the patches that I've reviewed:


> Erik Hovland (7):
>       Makes sure to check any return values
>       Makes sure a value is returned by the function.
>       Compare unsigned values instead of subtracting them.
>       Make sure variables are initialized before used.
>       Make sure that we have the right types.
>       Protect against resource leaks.
> 
> Stefan Richter (3):
>       Fix segfault in juju's handle_arm_request


HTH

-- 
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver

System stopped. Hit any user to continue.



