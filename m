Message-ID: <3F315D1F.3070706@bitplanet.net>
From: Kristian Hogsberg <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Announce: Nosy, pcilynx based IEEE1394 sniffer
References: <3F30083B.2030203@bitplanet.net> <200308060654.09937.bhards@bigpond.net.au>
In-Reply-To: <200308060654.09937.bhards@bigpond.net.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug  6 12:56:01 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brad Hards <bhards@bigpond.net.au>
Cc: linux1394-devel@lists.sourceforge.net

Brad Hards wrote:

[...]

> Nice. 
> Instead of writing your own GUI, it might be easier to adapt something like 
> Ethereal (http://www.ethereal.com), which has a lot of the hard stuff done. 
> There are a couple of options for how the interface between the kernel and 
> the application proper could be done - interface it into libpcap, or use a 
> custom Ethereal library (wiretip). Probably the latter makes more sense.
> If this is of interest, drop on over to ethereal-dev@ethereal.com

Hi Brad,

I haven't worked with ethereal, but I'm sure it would be a good idea to
set the nosy driver up as a backend for it.  What kind of functionality
does ethereal provide?  What kind of API must a backend implement? Is
there some kind of template language for describing higher level protocols?

However, I'm not currently working on the project, and if I were to pick
it up again, I'd be more inclined to work on some simple higher-level
protocol decoding, e.g. AV/C.

> Also, would libraw1394 allow us to snoop all the traffic to or from  _the host 
> node_?

No, the raw1394 interface isn't geared for this kind of use.  And just
to clear out any confusion, the nosy driver does not use raw1394, it
doesn't even use the Linux 1394 stack.  The driver is entirely
self-contained.

Kristian





