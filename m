From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [Linux1394-cvslog] rev 810 - branches/linux-2.4
Message-ID: <20030228230549.A30190@morpheus>
References: <E18ow65-0003Ua-00@zachery.phunnypharm.org> <20030301021410.GN2896@phunnypharm.org> <"from bcollins"@debian.org> <20030228222539.A30048@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030228222539.A30048@morpheus>; from dmaas@maasdigital.com on Fri, Feb 28, 2003 at 10:25:39PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 20:07:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

* Dan Maas (dmaas@maasdigital.com) wrote:
> Yes, I did add the ASYNC_STREAM code to ohci1394.c, but it was only a
> few extra lines and should do no harm since nobody will call it...

I should add that I'm not really dead-set on this patch, so if you
want to back it out, go ahead. I'm pretty sure the pci_pool conversion
is OK (it works for me), if you back out anything I would only remove
the ASYNC-specific stuff around lines 650 and 2700-2800.

You'll see I also brought over some whitespace changes from trunk -
those are to reduce the noise when diffing...

Regards,
Dan




