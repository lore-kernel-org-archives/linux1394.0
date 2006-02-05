From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: sbp2 fails if physical DMA disabled and payload >= page size
Message-ID: <20060206035912.GM22002@conscoop.ottawa.on.ca>
References: <43E6624A.1070005@s5r6.in-berlin.de> <20060205213054.GK22002@conscoop.ottawa.on.ca> <43E68B9A.60404@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43E68B9A.60404@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 20:01:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Feb 06, 2006 at 12:34:50AM +0100, Stefan Richter wrote:

> To correct myself: In case of eth1394 it was actually not the AR/AT 
> receive DMAs but the IR receive DMA which caused trouble. The underlying 
> problem seems similar. Remember "[PATCH] eth1394: workaround limitation 
> in rawiso routines"?

Right.  Sigh.

> >I don't know.  I'll add it to my list of things to look into when I get
> >time :)
> 
> Good. I will put a workaround into sbp2 until then.

OK.  It's a long list.

Cheers,
Jody

> -- 
> Stefan Richter
> -=====-=-==- --=- --==-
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



