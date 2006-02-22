From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: sbp2 patch release status
Message-ID: <20060223052315.GM3019@conscoop.ottawa.on.ca>
References: <43FB6383.9050302@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43FB6383.9050302@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 22 21:25:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan,

I've been trying to find time to deal with this since Sunday - thanks
for sending me the list :)

On Tue, Feb 21, 2006 at 08:01:23PM +0100, Stefan Richter wrote:
> Jody,
> 
> there are three sbp2 fixes in -mm (or just being enqueued for -mm) which 
> I recommend to be forwared to Linus before 2.6.16 is released, or rather 
> before 2.6.16 goes into its final -rc stage:
> "sbp2: fix another deadlock after disconnection"
> "sbp2: variable status FIFO address (fix login timeout)"
> "sbp2: update 36byte inquiry workaround (fix compatibility regression)"

OK.  I'll send those up tonight.

> I am not sure if "sbp2: prevent unloading of 1394 low-level driver" is 
> 2.6.16 material. It does prevent data loss --- and this is actually the 
> sole reason why I submitted the patch. But it is also somewhat of an 
> administrative change or feature change.

I think it can go up.  My criterion at this point is "if 2.6.16 was
released yesterday, would I be submitting this for -stable?"  Seems
reasonable in this case - it's low risk and fixes things.  Let me know
what you think.

> When the deadlock patch and inquiry+mode_sense patch are in Linus tree, 
> I plan to post downsized versions for -stable.

Sounds good, but 2.6.16 should be out soon anyway.

> (BTW, I had hoped to accomplish much bigger things with sbp2 in February 
> but then other unexpected duties came along...)

Don't we all?  Ideally, I'd have 3 1394 audio devices working in sync
now, recording to my laptop.  Instead, I can't even get a working host
adaptor for the thing :/

Cheers,
Jody

>
> Thanks,
> -- 
> Stefan Richter
> -=====-=-==- --=- =-=-=
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=103432&bid=230486&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



