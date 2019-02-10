Subject: Re: Content of buffer for receive_multichannel ctx in userspace
References: <20190205131400.GA25766@workstation>
From: Clemens Ladisch <clemens@ladisch.de>
Message-ID: <cff73d28-956b-a5ca-10f2-4b97a7d40735@ladisch.de>
Date: Sun, 10 Feb 2019 15:25:05 +0100
MIME-Version: 1.0
In-Reply-To: <20190205131400.GA25766@workstation>
Content-Language: en-US
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

Takashi Sakamoto wrote:
> I suspect that it is wrong to parse content of buffer for
> FW_CDEV_ISO_CONTEXT_RECEIVE_MULTICHANNEL ctx

> 	unsigned int *buf = (unsigned int *)&priv->chunk_ptrs[i];
> 	unsigned int iso_header = GUINT32_FROM_LE(buf[0]);

This code assumes that there is exactly one packet per chunk.  However,
in multichannel mode, the controller writes the data into the buffer
directly behind the end of the previous packet.

In the patch that added this feature, Stefan said:
| The big drawbacks of this mode are that buffer layout and interrupt
| generation necessarily differ from single-channel reception:  Headers
| and trailers are not stripped from packets, packets are not aligned with
| buffer chunks, interrupts are per buffer chunk, not per packet.

The multichannel receive format is also described in sections 10.2.1
and 10.6.1.1 of the OHCI 1.1 specification.


Regards,
Clemens



