From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso device driver side api question
Message-ID: <20030206191725.A2757@morpheus>
References: <1044576379.14324.737.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1044576379.14324.737.camel@stevek>; from kinnebergsteve@acmsystems.com on Thu, Feb 06, 2003 at 04:06:18PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  6 16:19:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: dmass@maasdigital.com, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> I'm currently working on a driver for TI's TSB12LV32 link layer chip,
> which is a non-PCI 1394 chip for use in embedded systems.  I'm just
> getting into the iso receive portion of the driver and was wondering
> about the *_iso_recv_set_channel_mask() functionality.  I see that it 
> has a direct correlation with the OHCI capabilities, but I'm wondering
> how generic that really is.

set_channel_mask() applies to multi-channel reception (i.e. receiving
packets from more than one isochronous channel on a single DMA
context). If your controller doesn't support multi-channel reception,
then *_iso_recv_init() should fail if multi-channel reception is
requested (iso->channel == -1). Multi-channel reception is a
specialized feature so don't worry if you can't implement it.

Regards,
Dan



