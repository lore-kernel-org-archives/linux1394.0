Subject: Re: rawiso 2.4 backport / ioctl stuff
From: Bob Ham <rah@bash.sh>
In-Reply-To: <20030302202712.A2204@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se>
	 <20030302181625.B2019@morpheus>
	 <1046651483.10533.16.camel@insanity.tek.net>
	 <20030302202712.A2204@morpheus>
Message-Id: <1046692568.10526.58.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  3 04:13:19 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-03-03 at 01:27, Dan Maas wrote:

> > Just out of interest, what does the DMA buffer contain?  Ie, why would
> > you need to access it?
> 
> The DMA buffer contains the packetized audio samples. Direct access
> allows you to avoid an extra copy of the samples.

I see.

And on that, how do you intend on organising the library?  What will be
calling the callbacks?  I assume they'll be originating from a dma
engine interrupt at some point?  You mentioned a "manual streaming" API;
how would that differ?

Cheers,

Bob

-- 
Bob Ham <rah@bash.sh>




