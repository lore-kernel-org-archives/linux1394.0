Subject: Re: How can I get the number of ISO channels of a card?
From: Damien Douxchamps <damien@douxchamps.net>
In-Reply-To: <439C097A.6030403@s5r6.in-berlin.de>
References: <1134279591.2425.11.camel@localhost>
	 <439C097A.6030403@s5r6.in-berlin.de>
Message-Id: <1134300814.2425.29.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 11 03:36:00 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hello Stephan,

Thanks for your fast reply.

On Sun, 2005-12-11 at 12:11 +0100, Stefan Richter wrote:
> Damien Douxchamps wrote:
> > Is there a way to obtain the number of ISO channels supported by an 1394
> > interface card?
> 
> Do you mean the number of iso recieve and transmit contexts? 

Yes. (I need to learn the proper words ;-) )

> ohci1394_pci_probe() contains two debug messages which print these 
> numbers which are obtained from hardware registers. You can compile the 
> drivers with "excessive debug logging" or just turn the two messages 
> below /* Determine the number of available IR and IT contexts. */ into 
> regular print macro. In July Travis Griggs posted a patch which does the 
> latter. http://marc.theaimsgroup.com/?t=112069682200007

Thus the info exists, this is very good news. But my question was not
very clear: I'm actually looking for a way to get this
"ohci->nb_iso_rcv_ctx" inside libdc1394 in order to avoid to assign
invalid ISO contexts.

Is there a way to get this number out of the kernel space into the
library? (I've never worked with ohci1394)

Many thanks,

Damien

-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, NAIST
 V_/_  http://chihara.aist-nara.ac.jp/





