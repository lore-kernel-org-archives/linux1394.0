Message-Id: <200403012239.i21Mdt0f030168@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Some VIA based OHCI adapters return bogus max_packet
In-Reply-To: <20040224193622.GL468@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 14:53:28 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

On 24 Feb, Ben Collins wrote:
>>  2. checks for other characteristic features of the affected
>>     adapters, e.g. OHCI version 1.0 or even a manufacturer ID(?),
>>  3. logs a warning, and finally
>>  4. overrides max_packet with 2048?
> 
> There are already VENDOR checks in ohci_initialize. Add another one for
> this card.

And should we also

    5. write the override value back into the bus options
       register?

Furthermore, should we add an override of 512 for everything that
is below 512? OHCI 1.0 and OHCI 1.1 both state that a max_rec
(IOW max_packet) of at least 512 shall be supported. However my
opinion is since the driver is Free Software, fixes for
hypothetical problems are not worth the mess. So far, only the
older VIA VT6306 variant has been reported to be broken this way.

(I will prepare a patch for your convenience as soon as the
feedback is complete.)
-- 
Stefan Richter
-=====-=-=-- --== ----=
http://arcgraph.de/sr/




