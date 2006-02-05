From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: sbp2 fails if physical DMA disabled and payload >= page size
Message-ID: <20060205213054.GK22002@conscoop.ottawa.on.ca>
References: <43E6624A.1070005@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43E6624A.1070005@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 13:33:07 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Feb 05, 2006 at 09:38:34PM +0100, Stefan Richter wrote:
> [...]
> 
> Eth1394 is affected by the same problem AFAIU but has a workaround for that.

I doubt that, actually.  The MTU is too low.

> Is there a way to implement split buffers > PAGE_SIZE for ohci1394's AR 
> and AT request contexts?

I don't know.  I'll add it to my list of things to look into when I get
time :)

Cheers,
Jody

> -- 
> Stefan Richter
> -=====-=-==- --=- --=-=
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



