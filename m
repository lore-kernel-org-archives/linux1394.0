Message-ID: <4D46ABB5.40104@ladisch.de>
Date: Mon, 31 Jan 2011 13:31:49 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: nosy: should work on Power Mac G4 PCI too
References: <201101311209.p0VC9stm017392@mercury.physics.adelaide.edu.au>
In-Reply-To: <201101311209.p0VC9stm017392@mercury.physics.adelaide.edu.au>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

Jonathan Woithe wrote:
> Stefan Richter wrote:
> > Jonathan Woithe pointed out that the first board generation of Power Mac
> > G4 ("Yikes", those with PCI graphics) still had a PCILynx controller
> > like their G3 predecessors (but not the later AGP models).
> 
> Note that I have not personally verified this so I don't know it to
> immutably true.  I only recall being told it at some point.
> 
> Doing a quick google search, a
> 
>   http://lowendmac.com/roadapples/yikes.html
> 
> I find:
> 
>   The "Yikes!" Power Mac G4 is essentially a blue & white Power Mac G3 with
>   a better CPU and the loss of the ADB port.
> 
> So if that's the case then there seems to be a reasonable chance that the
> information I recall is correct.

More googling confirms this:

http://en.wikipedia.org/wiki/Power_Macintosh_G3_(Blue_&_White) says:
| Revision B 350, 400 and 450 MHz units use the same motherboard as the first
| "Yikes" version of Power Mac G4 systems at 350 and 400 MHz ("Sawtooth" AGP-
| based G4s used a different board)

http://www.digitalprosound.com/2001/10_oct/news/motu_828.htm says:
| 'Blue and White' G3 PowerMacs, as well as the original 'Yikes' G4 desktop,
| do not support multiple 828s connected to their built-in FireWire ports due
| to the PCI-Lynx chip sets used in these models (although they do support
| a single 828 or multiple 828s with a FireWire adapter card).


Regards,
Clemens



