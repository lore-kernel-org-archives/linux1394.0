From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <20040203234618.960.qmail@web40612.mail.yahoo.com>
Subject: Re: libraw1394 AdressRangeMapping questions
Message-ID: <11853.1075878141@www4.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  3 23:03:00 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vladimir Avdonin <vldmrrr@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

> Guten Tag,  
 
:-) 
  
> --- Alexander Neundorf <a.neundorf-work@gmx.net> wrote: 
... 
> > Maybe you can describe a bit more what you want to do. I'd suggest 
> > setting up some arm areas, and the  associated handlers should be  
> > responsible to receive the data which you write there.  
>  
> Well, I am designing sort of cross between digital video camera and analog

> data acquisition interface for biological research. The board has an  
> embedded processor running linux but the actual task of data acquisition
and 
> streaming is controlled by fpga. The acquisition parameters are set up by
user 
> on desktop and are fed to fpga through set of memory mapped registers and 

> sram memory. I can not see what could be wrong with directly exposing
these 
> to software running on desktop. Well, directly is still through the arm
area 
> handlers. 
> But having read buffers in kernel memory for such areas is not needed. 
 
Well, sounds reasonable :-) 
Nevertheless you should set up an arm area and handle the register access
via 
the arm handlers. You can also set up a big area which contains all
registers.  
When one quadlet of this big arm area is accessed (read/written), you can 
check the offset and map this offset to the corresponding fpga register.
This is 
no big overhead I'd say (and doesn't need a kernel patch). 
 
Bye 
Alex 
 

-- 
GMX ProMail (250 MB Mailbox, 50 FreeSMS, Virenschutz, 2,99 EUR/Monat...)
jetzt 3 Monate GRATIS + 3x DER SPIEGEL +++ http://www.gmx.net/derspiegel +++




