Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <87dbc1a90e06eab2026f300c300c0ddb@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: phys_dma = 0 does what?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 20 14:46:09 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Looking at the driver source (ohci.c) ... there's this module parameter 
to turn on/off dma. By default it's on. If I suspect problems with dma 
though, this seems like something handy to turn off and see what 
happens. BUT... it doesn't look like it does anything other than change 
some register setup. I would have expected, that if the registers that 
configure DMA transfers are turned, off I'd see some other code linked 
to that variable that got the job done some other way.

--
Travis Griggs
Objologist
"Conference calls: the appearance of doing work without the substance 
thereof" -- Bruce Boyer


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




