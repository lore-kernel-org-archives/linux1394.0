Subject: Re: write to firewire HD directly?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <Pine.GSO.4.60.0502260911080.25516@biron.usc.edu>
References: <20050226164836.C098B88AEC@sc8-sf-spam1.sourceforge.net>
	 <Pine.GSO.4.60.0502260911080.25516@biron.usc.edu>
Message-Id: <1109453440.898.23.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 26 13:38:59 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bing Bai <bbai@sipi.usc.edu>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sat, 2005-02-26 at 09:35 -0800, Bing Bai wrote:
> Hello,
> 
> We have a sensor communicating with PC through 1394 in isochronous mode. 
> Is it possible to attach an external 1394HD to the same bus and record 
> the data from sensor to HD directly?

Not unless you can program the firmware on the HDD to do so. There was a
SBP-3 spec being developed that would add iso capability, but it was
probably restricted to standardized iso streams like IEC 61883 for DV,
MPEG-2, etc. In any case, I do not know if that was ever finalized let
alone any products developed.





