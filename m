From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <3F49D2BA.2060009@ict.tuwien.ac.at>
Subject: Re: libraw1394: allocating ARM buffer with vmalloc (Re: libraw1394 release coming)
Message-ID: <966.1061878315@www47.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 25 23:13:08 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

> a.neundorf-work@gmx.net wrote: 
> >>Now we always use vmalloc to allocate these buffers. I removed your   
> >>check of the size (your patch used vmalloc for buffers > 128 kb and   
> >>kmalloc for smaller ones). I think it does not make much sense to check 

>  
> >>against 128 kb. If we do such check, the size of a page as limit would  

> >>make more sense (using kmalloc for buffers up to one page and and   
> >>vmalloc for bigger ones), but IMHO it should be OK to generally use  
> >>vmalloc.  
 
Ok. Here is the mail I mentioned: 
http://sourceforge.net/mailarchive/message.php?msg_id=5055683 
 
Bye 
Alex 
 

-- 
COMPUTERBILD 15/03: Premium-e-mail-Dienste im Test
--------------------------------------------------
1. GMX TopMail - Platz 1 und Testsieger!
2. GMX ProMail - Platz 2 und Preis-Qualitätssieger!
3. Arcor - 4. web.de - 5. T-Online - 6. freenet.de - 7. daybyday - 8. e-Post




