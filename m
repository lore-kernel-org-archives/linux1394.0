Subject: Re: Content of buffer for receive_multichannel ctx in userspace
References: <20190205131400.GA25766@workstation>
 <cff73d28-956b-a5ca-10f2-4b97a7d40735@ladisch.de>
 <alpine.DEB.2.21.1902111017450.3243@laptop>
 <3aff700b-0097-184b-dd0a-434d9504a13f@ladisch.de>
 <20190222090351.GA23280@workstation> <20190224145552.GA11178@workstation>
From: Clemens Ladisch <clemens@ladisch.de>
Message-ID: <cf4c69df-3e9c-ae4a-8f4e-594799f288e1@ladisch.de>
Date: Tue, 26 Feb 2019 12:43:09 +0100
MIME-Version: 1.0
In-Reply-To: <20190224145552.GA11178@workstation>
Content-Language: en-US
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

Takashi Sakamoto wrote:
> By the way, I have a question about IT context to handle packets for
> multiple isochronous channels. In 1394 OHCI specification, the context
> is not tight coupled to the channels, thus it seems to be possible.

The IT context's DMA hardware sends (at most) one packet per isochronous
cycle.  So this is not possible unless packets can be interleaved
(sample rate below 32 kHz?).


Regards,
Clemens



