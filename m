Subject: Re: Initialization Differences between Windows and Linux OHCI
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <1087825519.6295.31.camel@HI260045.de.bosch.com>
References: <1087472872.5348.10.camel@HI260045.de.bosch.com>
	 <20040617125346.GB29153@localhost>
	 <1087798467.5380.21.camel@HI260045.de.bosch.com>
	 <1087800272.2716.13.camel@dell>
	 <1087825519.6295.31.camel@HI260045.de.bosch.com>
Message-Id: <1087832248.2638.19.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 21 08:38:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Cc: linux1394 mailing list <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-06-21 at 06:45, Danilo Reinhardt wrote:
> >Snooper mode is not part of the OHCI spec.
> Yes, it is'nt part of ohci, but implemented by ti. But it isnt as simple
> as with the lynx cards. You have to slightly modify the card and the
> bios. 
> 
> - pull MFUNC 1 (pin1) low
> - set highest bit in serial eeprom address 0x17

This is very interesting.  I didn't see it in TI's normal
documentation.  Do you have additional documentation regarding this
snooper mode capability?

> 
> After that the chip should be in snoop mode, with windows and a special
> commercial driver from nital it works. With linux only after a softboot
> from windows. 

Without documentation as to what the special Windows driver is doing,
it'll be pretty hard to figure out what needs to be done in Linux.

-- 
Steve Kinneberg




