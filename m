From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <402441AD.4050105@key.net>
Subject: Re: raw1394_iso_recv_flush()
Message-ID: <3038.1076310702@www1.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  8 23:12:11 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: linux1394-devel@lists.sourceforge.net

> What is the correct way to use the subject? 
>  
> I want to sync off the sync bit of a start of frame, then loop_iterate  
> to get data. But that might not drain the bus. So I have to call this  
> guy. But I need to have timeout too, so I precursor any loop_iterate  
> with a 5 second poll(). What exactly is the pattern one would use to get  
> all of a fixed amount of data as quick as possible, but also support the  
> timeout of 5 seconds? I don't want to wait 5 seconds to get all the data  
> when it's really there. 
 
I use it this way: I start an iso recv and receive data. I know how much
packets 
I want to receive. I start receiving. My main loop has a timeout of 0.1
seconds. If 
it happens that I didn't receive new iso packets for let's say 0.5 seconds,
but I 
still don't have them all, I call iso_recv_flush(). The flushed packets will
be 
received via your normal iso recv handler. 
 
Bye 
Alex 
 

-- 
GMX ProMail (250 MB Mailbox, 50 FreeSMS, Virenschutz, 2,99 EUR/Monat...)
jetzt 3 Monate GRATIS + 3x DER SPIEGEL +++ http://www.gmx.net/derspiegel +++




