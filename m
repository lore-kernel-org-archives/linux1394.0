From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <4027CA75.6030604@key.net>
Subject: Re: raw1394_iso_recv_flush()
Message-ID: <7454.1076395964@www11.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  9 22:53:04 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: linux1394-devel@lists.sourceforge.net

You wrote: 
... 
> So does a flush do an implicent loop_iterate then? 
 
It calls into the kernel, and if there are packets found, they will be
delivered the 
same way the other packets have been delivered. I.e. you still have to check

the fd and call loop_iterate() if required. 
 
Bye 
Alex 
 

-- 
GMX ProMail (250 MB Mailbox, 50 FreeSMS, Virenschutz, 2,99 EUR/Monat...)
jetzt 3 Monate GRATIS + 3x DER SPIEGEL +++ http://www.gmx.net/derspiegel +++




