Message-ID: <1347290775.3071.1.camel@lorien2>
Subject: Re: [RFC] DMA mapping error check analysis
From: Shuah Khan <shuah.khan@hp.com>
Date: Mon, 10 Sep 2012 09:26:15 -0600
In-Reply-To: <504D9C70.5000102@ladisch.de>
References: <1346595257.4377.5.camel@lorien2>
	<1347033200.2603.19.camel@lorien2> <504D9C70.5000102@ladisch.de>
Mime-Version: 1.0
Reply-To: shuah.khan@hp.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sf.net, LKML <linux-kernel@vger.kernel.org>, shuahkhan@gmail.com


> >
> > http://linuxdriverproject.org/mediawiki/index.php/DMA_Mapping_Error_Analysis
> 
> > File Name                  # of calls  Status 	
> > drivers/firewire/core-iso.c   1        Unmap Broken
> > drivers/firewire/ohci.c       1        Unmap Broken
> 
> In ohci.c, ar_context_release() takes care of cleanup.
> 
> In core-iso.c, on failure, the callers are responsible to call
> fw_iso_buffer_destroy() eventually.  (ioctl_create_iso_context()
> doesn't do this correctly if it's called multiple times.)
> 

Thanks. I updated the page with your comments. I moved ohci.c to Good
status and left core-iso.c in Unmap Broken in case
ioctl_create_iso_context() case is worth fixing.

-- Shuah


