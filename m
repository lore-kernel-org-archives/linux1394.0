Subject: OHCI physical upper bound
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1075160877.6862.230.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 26 15:52:39 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Is there a reason why ohci1394.c sets the physical upper bound register
to 0xffff0000 (for an address of 0xffff00000000?  It effectively makes
the majority of the 1394 address space useless as requests to addresses
in the range 0x000000000000 to 0xffff00000000 are not passed on through
the async receive context.

Also, the OHCI spec says the the physical upper bound register is
optional, and if not present, it is effectively set to 0x00010000 (for
an address of 0x000100000000).  The value 0xffff0000 is maximum allowed
to be set by software.  Wouldn't it make more sense to set it to the
same value as OHCI chips that don't support writes to the physical upper
bound register?
 
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





