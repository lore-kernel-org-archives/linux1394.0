From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: BUG
Message-ID: <20030128222100.C10576@morpheus>
References: <Pine.LNX.4.50.0301281856390.8877-100000@nemesis.cs.yorku.ca>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.50.0301281856390.8877-100000@nemesis.cs.yorku.ca>; from hogue@cs.yorku.ca on Tue, Jan 28, 2003 at 07:02:10PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 28 19:22:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net

* Andrew Hogue (hogue@cs.yorku.ca) wrote:
> It turns out that we had 1GB of memory on this machine and the fix was
> simply to limit it to 512MB.  This seems to have fixed the bug and it
> works properly in DMA mode now.

Yes, this is a bug in video1394. It has not been re-written for the
new PCI DMA API, so it breaks on highmem machines.

Ben, what do you think about checking this:

#ifdef CONFIG_HIGHMEM
#error don't try to use video1394

Regards,
Dan



