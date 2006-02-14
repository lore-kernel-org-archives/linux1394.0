From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] ohci1394: cleanup the "Unexpected PCI resource length" warning.
Message-ID: <20060215032303.GM3072@conscoop.ottawa.on.ca>
References: <20060213041434.GH3072@conscoop.ottawa.on.ca> <43F09C85.1050304@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43F09C85.1050304@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 14 19:25:12 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Feb 13, 2006 at 03:49:41PM +0100, Stefan Richter wrote:
> [...]
> >+		PRINT(KERN_WARNING, "PCI resource length of %lx too small!",
> > 		      pci_resource_len(dev, 0));
> 
> What about 0x%lx or %ld as format string?

Good point.  I'll go with 0x.

Applied

Jody

> -- 
> Stefan Richter
> -=====-=-==- --=- -==-=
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



