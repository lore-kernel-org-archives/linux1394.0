From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <20040202175435.56427.qmail@web40603.mail.yahoo.com>
Subject: Re: libraw1394 AdressRangeMapping questions
Message-ID: <15820.1075792597@www37.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  2 23:17:06 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vladimir Avdonin <vldmrrr@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

Dobrui dyen !  
 
(or something like that) 
 
> Hi, 
>  
> First, if anyone could suggest an example code using libraw arm I could 
> figure my questions from there. 
>  
> Otherwise, I have the following questions. The raw1394 uses complete 64 
> bit address when registering a range. That includes node address bits.  
 
No. Although the addresses are 64 bit they don't include the node address
bits. Actually only 48 bits are 
used, but there are no 48-bit ints. 
 
> Since after bus reset node can change should the user code reallocate all
address 
> ranges?  
 
No, they stay valid. 
 
> It seems that the only way to do that currently is to unregister/register
ranges which  
> is somewhat expensive as it involves kernel memory de/allocation. 
 
Start with a valid address in the firewire address space (e.g.
0x100000000000LL) and then try  
to use it. If it fails, increment the address by some amount (e.g. 1K) until
raw1394_arm_register() succeeds. 
  
> Also, raw1394 allocates real kernel memory for mapped range read buffer. I

> was going to map hardware registers and sram at fixed physical addresses
onto 
 
I would not do this. Do you really want to expose hardware registers
directly to the rest of the world via 
firewire ? 
 
> ieee1394 bus, so allocating memory in kernel is pure waste. Should I
modify raw1394 to  
> provide for buffer-less address range? Or maybe there is a better approach
to do what I  
> want using libraw? 
 
Maybe you can describe a bit more what you want to do. I'd suggest setting
up some arm areas, and the 
associated handlers should be responsible to receive the data which you
write there. 
 
Bye 
Alex 
 

-- 
GMX ProMail (250 MB Mailbox, 50 FreeSMS, Virenschutz, 2,99 EUR/Monat...)
jetzt 3 Monate GRATIS + 3x DER SPIEGEL +++ http://www.gmx.net/derspiegel +++




