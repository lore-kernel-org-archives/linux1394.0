Subject: Re: libraw1394: setting the minimal nb of packets received before
	poll returns
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <42285A16.7050106@joow.be>
References: <20050222172902.GV9231@conscoop.ottawa.on.ca>
	 <20050222173733.GB2711@us.ibm.com>
	 <20050303220752.GS1111@conscoop.ottawa.on.ca>
	 <20050303232235.GC16078@us.ibm.com> <422851AB.3020909@joow.be>
	 <42285A16.7050106@joow.be>
Message-Id: <1109944947.11854.3.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  4 06:09:06 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2005-03-04 at 13:52 +0100, Pieter Palmers wrote:
> OK,
> 
> after digging (too) deep into the linux1394 stuff I conclude that the 
> behaviour I want is what the ohci1394/ieee1394/raw1394 is supposed to 
> do. Just setting the irq_interval should do the trick (if possible).

irq_interval parameter is exposed for tweaking in libiec61883. Check the
header.

> I also found why my stuff doesn't behave as expected: I use libiec61883 
> for the amdtp transmission/reception. This library opens the raw1394 
> device in the RAW1394_DMA_PACKET_PER_BUFFER mode. I don't know why 
> though (Dan?).

I was not sure which I should use here not knowing the nature of the
amdtp data and handling. I asked another developer who helped with the
amdtp, and he indicated packet-per-buffer seems ok. Go ahead and change
it in libiec61883 and let me know if it works any better for you.





