From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: ieee1394 mismerge
Message-ID: <20060117190702.GA21325@conscoop.ottawa.on.ca>
References: <43C4078A.1020302@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43C4078A.1020302@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 17 11:09:07 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Jan 10, 2006 at 08:14:18PM +0100, Stefan Richter wrote:
> Jody,
> 
> I just noticed that your "Remove amdtp, cmp drivers" patch was only 
> partially applied in your git tree. amdtp.[ch] and cmp.[ch] are still 
> there. The same partial patch is seen in Linus' tree.

OK, these have now been removed in Linus' tree.  Thanks for pointing
this out.

Cheers,
Jody

> 
> http://www.kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git;a=commitdiff;h=7301c8d3a05dc52d33598364da7c4eb6ab6357eb
> http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=7301c8d3a05dc52d33598364da7c4eb6ab6357eb
> 
> It became apparent because people are still busy fixing amdtp:
> http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=7ff92053ddff48d9d7908a353bd85f893944463e
> 
> I have not checked yet for any other discrepancies in your or Linus' tree.
> -- 
> Stefan Richter
> -=====-=-==- ---= -=-=-
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://ads.osdn.com/?ad_id=7637&alloc_id=16865&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



