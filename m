From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: DMA to a specific address.
Message-ID: <20030606195423.A26957@morpheus>
References: <3EE1074B.10605@cs.unc.edu>
Mime-Version: 1.0
In-Reply-To: <3EE1074B.10605@cs.unc.edu>; from hensley@cs.unc.edu on Fri, Jun 06, 2003 at 05:27:39PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  6 16:55:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Justin Hensley <hensley@cs.unc.edu>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

* Justin Hensley (hensley@cs.unc.edu) wrote:
> I have an nForce2 motherboard, and I want to DMA video straight from 
> firewire to texture memory.  It seems like this should be possible with 
> an nForce motherboard, since the the video card memory is shared with 
> the main memory.  Nvidia has an API for allocating video memory.  I'd 
> like to tell the video1394 subsystem to use the address that I get from 
> the nvidia API. 

Basically what you need to do is find the PCI bus address of the
target buffer. Once you have a valid PCI bus address, you can do any
kind of DMA operation you want.

Now, where do you get the PCI bus address? If you can get a struct
page* pointer for pages in the memory buffer, you can map them onto
the bus, which gives you the bus address. One way to do this might be
to look up the user-mode address in the process page tables to see
what pages it is mapped to.

I suggest that you get a copy of "Linux Device Drivers", 2nd ed, by
Rubini and Corbet. That book has detailed explanations for all this
memory mapping voodoo.

In any case, you are going to be hindered by the fact that Nvidia does
not provide the sources to parts of their drivers. It may not be
possible to decipher the way they set up their memory mappings.

Regards,
Dan



