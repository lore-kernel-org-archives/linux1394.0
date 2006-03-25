From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] video1394: be quiet
Message-ID: <20060326011025.GI9682@conscoop.ottawa.on.ca>
References: <43FEE4C1.8020909@gentoo.org> <44061835.2010600@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <44061835.2010600@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 25 17:13:01 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Daniel Drake <dsd@gentoo.org>, linux1394-devel@lists.sourceforge.net

On Wed, Mar 01, 2006 at 10:55:01PM +0100, Stefan Richter wrote:
> 
> I can't voice an opinion here because I don't know the usage patterns of 
> video1394. However while supporting sbp2 users I am sometimes needing 
> more verbose debug logs from them (usually from layers below or above 
> sbp2, not sbp2 itself). If these people are not in a position to compile 
> their own kernel, they can't generate such logs. It'd be nice in such 
> situations if log verbosity could be raised via module load parameter or 
> sysfs.

Yeah.  I got about halfway through a patch to do that a while ago, but
then ran out of time and forgot about it.  It's still on my (extensive)
list of things to do.

Cheers,
Jody

> Note however that I (a) don't know if above messages from video1394 fall 
> into a similar category and (b) don't advocate to bloat stock kernels 
> with dormant debug logging capability, let alone always-on debug logging.
> -- 
> Stefan Richter
> -=====-=-==- --== ----=
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by xPML, a groundbreaking scripting language
> that extends applications into web and mobile media. Attend the live webcast
> and join the prime developer group breaking into this new coding territory!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=110944&bid=241720&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



