Message-ID: <439C097A.6030403@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How can I get the number of ISO channels of a card?
References: <1134279591.2425.11.camel@localhost>
In-Reply-To: <1134279591.2425.11.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 11 03:13:00 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <damien@douxchamps.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Damien Douxchamps wrote:
> Is there a way to obtain the number of ISO channels supported by an 1394
> interface card?

Do you mean the number of iso recieve and transmit contexts? 
ohci1394_pci_probe() contains two debug messages which print these 
numbers which are obtained from hardware registers. You can compile the 
drivers with "excessive debug logging" or just turn the two messages 
below /* Determine the number of available IR and IT contexts. */ into 
regular print macro. In July Travis Griggs posted a patch which does the 
latter. http://marc.theaimsgroup.com/?t=112069682200007

I don't know about PCILynx.
-- 
Stefan Richter
-=====-=-=-= ==-- -=-==
http://arcgraph.de/sr/



