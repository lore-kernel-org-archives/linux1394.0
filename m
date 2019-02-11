Date: Mon, 11 Feb 2019 10:26:06 +0900 (JST)
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: Content of buffer for receive_multichannel ctx in userspace
In-Reply-To: <cff73d28-956b-a5ca-10f2-4b97a7d40735@ladisch.de>
Message-ID: <alpine.DEB.2.21.1902111017450.3243@laptop>
References: <20190205131400.GA25766@workstation>
 <cff73d28-956b-a5ca-10f2-4b97a7d40735@ladisch.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>, stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

Hi,

On Sun, 10 Feb 2019, Clemens Ladisch wrote:

> Takashi Sakamoto wrote:
>> I suspect that it is wrong to parse content of buffer for
>> FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL ctx
>
>> 	unsigned int *buf = (unsigned int *)&priv->chunk_ptrs[i];
>> 	unsigned int iso_header = GUINT32_FROM_LE(buf[0]);
>
> This code assumes that there is exactly one packet per chunk.  However,
> in multichannel mode, the controller writes the data into the buffer
> directly behind the end of the previous packet.
>
> In the patch that added this feature, Stefan said:
> | The big drawbacks of this mode are that buffer layout and interrupt
> | generation necessarily differ from single-channel reception:  Headers
> | and trailers are not stripped from packets, packets are not aligned with
> | buffer chunks, interrupts are per buffer chunk, not per packet.
>
> The multichannel receive format is also described in sections 10.2.1
> and 10.6.1.1 of the OHCI 1.1 specification.

Thanks for the above. I did further work and realized that I did access to 
wrong position of the buffer. Furthermore my calculation for chunks 
to queue is wrong and the access is for the buffer already queued...

By the way, do you know any userspace application as examples of 
multichannel (buffer-fill) mode? I have some difficulty to handle any 
packet cross boundary of the end of buffer chunk...


Thanks

Takashi Sakamoto



