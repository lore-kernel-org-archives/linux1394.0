Message-ID: <3E71EE74.8000402@oxsemi.com>
From: Duncan Beadnell <duncan.beadnell@oxsemi.com>
MIME-Version: 1.0
Subject: Re: 200GB WD drive only 137GB usable
References: <20030313220255.GA1396@cicero.werkleitz.de>
In-Reply-To: <20030313220255.GA1396@cicero.werkleitz.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 14 07:07:25 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dear All,

Just to clarify the situation, the OXFW911 does not natively support 
48-bit ATA6 commands. However, with some external logic (i.e. a hardware 
modification) and use of version 3.7 firmware, such commands can be 
supported.

Firmware version 3.7 supports all drives in any master/slave/dual 
combination.

If the hardware mod is present, any drive can be used to its full 
capacity. If the hardware mod is not present, Maxtor ATA6 drives can be 
used to full capacity, but drives from any other manufacturer will be 
truncated to 128GiB. There are no limitations for ATAPI drives.

Interested parties may be glad to hear that the OXUF922 natively 
supports the full extent of all ATA/ATAPI drives, with the additional 
benefits of Firewire800 (1394B) and USB2.


regards,

Duncan.

-- 
Duncan Beadnell                      Email: duncan.beadnell@oxsemi.com
Senior R&D Engineer            Direct Line:         +44 (0)1235 824907
______________________________________________________________________
Oxford Semiconductor Ltd,              Switchboard: +44 (0)1235 824900
25 Milton Park,                                Fax: +44 (0)1235 821141
Abingdon, Oxfordshire,                         Web:     www.oxsemi.com
OX14 4SH, UK.





