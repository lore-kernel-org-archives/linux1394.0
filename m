Message-ID: <42285A16.7050106@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: libraw1394: setting the minimal nb of packets received before
 poll returns
References: <20050222172902.GV9231@conscoop.ottawa.on.ca> <20050222173733.GB2711@us.ibm.com> <20050303220752.GS1111@conscoop.ottawa.on.ca> <20050303232235.GC16078@us.ibm.com> <422851AB.3020909@joow.be>
In-Reply-To: <422851AB.3020909@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  4 04:54:08 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net, ddennedy@users.sourceforge.net

OK,

after digging (too) deep into the linux1394 stuff I conclude that the 
behaviour I want is what the ohci1394/ieee1394/raw1394 is supposed to 
do. Just setting the irq_interval should do the trick (if possible).

I also found why my stuff doesn't behave as expected: I use libiec61883 
for the amdtp transmission/reception. This library opens the raw1394 
device in the RAW1394_DMA_PACKET_PER_BUFFER mode. I don't know why 
though (Dan?).

Any thoughts still welcome,

Pieter

Pieter Palmers wrote:

> Hi all,
>
> I was wondering: is there any way to ask libraw1394 to delay the poll 
> return (or block raw1394_loop_iterate) untill a minimum number of 
> packets is received? Using the irq_interval parameter it's possibe to 
> set the maximum nb of packets, but I can't find any clues about 
> setting the minimum nb of packets.
>
> I'd like to be able to set such a minimum in order to lower the 
> overhead involved. I'm experimenting with a JACK audio driver for 
> AMDTP devices, and I noticed that polling the raw1394 fd returns every 
> one or two packets. Knowing that the packets each contain 8 audio 
> samples, this means that there is quite some unnescessary overhead 
> when using sane buffer sizes on the JACK side (e.g.128 samples).
>
> It would be even better if I would be able to set the interrupt 
> interval to an exact number of packets. This would allow me to 
> eliminate a buffer level:
>
> The current driver design polls the raw1394 fd, and calls 
> raw1394_loop_iterate to receive the packets. The recv callback 
> function extracts the audio samples from the packet and puts these 
> samples in an intermediate ringbuffer. It also maintains a count of 
> how many audio samples are received. Once the number of received 
> samples is bigger than the buffer size on the JACK side, the 
> ringbuffer is read out to fill the buffer on the JACK side.
>
> If I would know that polling the fd wouldn't return before a specific 
> nb of packets is received (JACK buffer size/8 in this case), it would 
> be possible to directly decode the packets into the jack buffer. This 
> isn't possible otherwise because this JACK buffer has to be filled in 
> one operation.
>
> Any thoughts?
>
> Greets,
>
> Pieter Palmers
> Freebob developer
> freebob.sf.net
>
>
>
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now.
> http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>




