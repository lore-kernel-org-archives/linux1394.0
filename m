From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: DMA problem with OHCI and TI TSB12LV26 Controller
Message-ID: <20021104022538.A1541@morpheus>
References: <3DC569BC.4000804@cs.unc.edu> <1036350825.23448.64.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1036350825.23448.64.camel@kino.dennedy.org>; from dan@dennedy.org on Sun, Nov 03, 2002 at 02:13:44PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov  3 23:26:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Justin Hensley <hensley@cs.unc.edu>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> > On another note, video1394 fails to return vaild data if you have a 
> > machine with more than 1GB of memory (our machines have 2GB, so we've 
> > had to add a boot time kernel option to artifically limit the amount 
> > memory that the system sees)
> 
> This is a reported problem, but I don't have a 1GB machine to help debug
> this, and I don't the potential source of the bug to even begin.

Could it be that video1394 is still using the old virt_to_bus() DMA
API? I think that is non-functional on highmem configurations, thus
the problems with >1GB memory. 

If that is the case, then the solution is to switch video1394 over to
the new PCI DMA API (enough TLAs for ya?) or wait until my rawiso code
reaches a usable state. (should be soon, I promise =)

Regards,
Dan



