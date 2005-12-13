Subject: Re: How can I get the number of ISO channels of a card?
From: Damien Douxchamps <damien@douxchamps.net>
In-Reply-To: <439DCCBF.3000506@s5r6.in-berlin.de>
References: <1134279591.2425.11.camel@localhost>
	 <439C097A.6030403@s5r6.in-berlin.de> <1134300814.2425.29.camel@localhost>
	 <439C13FA.8040401@s5r6.in-berlin.de> <1134308184.2425.60.camel@localhost>
	 <439C4D48.8000702@s5r6.in-berlin.de> <1134394275.2345.49.camel@localhost>
	 <439DCCBF.3000506@s5r6.in-berlin.de>
Message-Id: <1134470525.4274.19.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 13 03:07:07 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hello Stephan,

On Mon, 2005-12-12 at 20:17 +0100, Stefan Richter wrote:
> Channels (and bandwidth) are explained in IEEE 1394 or in Don Anderson's 
> FireWire book. IR/IT contexts (DMA contexts) are explained in the OHCI 
> specification, which is available at no cost. There is a link to OHCI 
> 1.1 at www.linux1394.org.

[snip]

> Keep in mind though that we are speaking solely about OHCI hardware, not 
> any other kind of FireWire link layer controller. So again, a "channel" 
> is a bus-wide address defined by IEEE 1394 whereas a "DMA context" is a 
> local programmable hardware facility defined by OHCI. IEEE 1394 is not 
> concerned with DMA. And one nit: Neither spec uses a term "DMA channel".

WOW! Great tutorial! Thank you very much. :-) I'll have to read it a few
times to let your wise words sink into my poor brain ;-)

Given that everything does not seem to be ready in the 1394 kernel
drivers and libraw1394, I will first implement in libdc1394 a "quick
hack" that will already do the job better than a manual setting of the
ISO channels. Once the function is defined it will be easy to upgrade it
to do more complex stuff (e.g. take the speed map into account).

I may come back with more questions in the future but I have good
reference now. Thanks again!

Damien

-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, NAIST
 V_/_  http://chihara.aist-nara.ac.jp/





