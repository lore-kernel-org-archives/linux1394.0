Subject: Re: 200GB WD drive only 137GB usable
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <3E71EE74.8000402@oxsemi.com>
References: <20030313220255.GA1396@cicero.werkleitz.de>
	 <3E71EE74.8000402@oxsemi.com>
Message-Id: <1047721947.1038.9.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 15 01:51:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Duncan Beadnell <duncan.beadnell@oxsemi.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,

Is this firmware update downloadable somewhere? And is it possible
to update any enclosure with an 911?

Greetings,

Jurgen

On Fri, 2003-03-14 at 16:00, Duncan Beadnell wrote:
> Dear All,
> 
> Just to clarify the situation, the OXFW911 does not natively support 
> 48-bit ATA6 commands. However, with some external logic (i.e. a hardware 
> modification) and use of version 3.7 firmware, such commands can be 
> supported.
> 
> Firmware version 3.7 supports all drives in any master/slave/dual 
> combination.
> 
> If the hardware mod is present, any drive can be used to its full 
> capacity. If the hardware mod is not present, Maxtor ATA6 drives can be 
> used to full capacity, but drives from any other manufacturer will be 
> truncated to 128GiB. There are no limitations for ATAPI drives.
> 
> Interested parties may be glad to hear that the OXUF922 natively 
> supports the full extent of all ATA/ATAPI drives, with the additional 
> benefits of Firewire800 (1394B) and USB2.
> 
> 
> regards,
> 
> Duncan.
-- 
Jurgen Kramer <gtm.kramer@inter.nl.net>




