Message-ID: <3EE239B5.4070600@cs.unc.edu>
From: Justin Hensley <hensley@cs.unc.edu>
MIME-Version: 1.0
Subject: Re: DMA to a specific address.
References: <3EE1074B.10605@cs.unc.edu> <20030606195423.A26957@morpheus>
In-Reply-To: <20030606195423.A26957@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun  7 12:16:02 2003
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Let me rephrase the question:

Let's say I have the user-space address of a chunk memory.  Is it 
possible to figure out the kernel virtual address, and then tell the 
firewire subsystem to DMA the data to there?

I've been talking with one of the linux driver developers at nvidia 
about getting this to work:

"...
> > >Maybe the best approach is to use pixel data range to get a chunk
> > >of video memory, then setup your firewire cameras to dma into that?
> > >  
> > >

> > Yeah, that's what I want to do.  I'm try talking to some of the firewire 
> > developers to see if it is possible to set the DMA location. 


> I expect that's possible.  The only tricky part might be translating
> from the userspace address that pixel data range gives you back
> to the kernel virtual address, which is what I assume you need to
> setup the DMA.
"

thanks!
-j





