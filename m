From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <3F4A2636.4040200@ict.tuwien.ac.at>
Subject: Re: libraw1394: inconsistent data types
Message-ID: <14336.1061878006@www47.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 25 23:08:04 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

> a.neundorf-work@gmx.net wrote: 
> > Very nice :-)  
> >   
> > Btw. could you please also have a look at the patches from Alexander 
> Unrau ? 
.... 
> 4) Maybe we should split the patch into two parts: I think the  
> set_buf/get_buf is much less invasive and could easily applied. The  
> memory mapping stuff might require a bit more discussion. 
>  
> Since I have no commit access to libraw1394, I could only commit the  
> kernel part. Therefore this should be done by somebody else. But  
> concerning the get_buf/set_buf stuff, I would support applying it (after  
> the patch was adapted to use the write system call like the other  
> libraw1394 functions do). For the mmap stuff I must take a closer look  
> at the code. 
>  
> Manfred 
 
Yes, personally I only applied the set_buf() function to my sources, since
this is 
the one missing most IMO. There is no other simple user-space way to set the

contents of an arm area. I didn't test the mmap() functions. 
 
Bye 
Alex 
 

-- 
COMPUTERBILD 15/03: Premium-e-mail-Dienste im Test
--------------------------------------------------
1. GMX TopMail - Platz 1 und Testsieger!
2. GMX ProMail - Platz 2 und Preis-Qualitätssieger!
3. Arcor - 4. web.de - 5. T-Online - 6. freenet.de - 7. daybyday - 8. e-Post




