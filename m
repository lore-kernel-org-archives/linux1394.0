Message-ID: <20040203234618.960.qmail@web40612.mail.yahoo.com>
From: Vladimir Avdonin <vldmrrr@yahoo.com>
Subject: Re: libraw1394 AdressRangeMapping questions
In-Reply-To: <15820.1075792597@www37.gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  3 15:47:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Guten Tag,

--- Alexander Neundorf <a.neundorf-work@gmx.net> wrote:

> > Also, raw1394 allocates real kernel memory for mapped range read buffer. I
> 
> > was going to map hardware registers and sram at fixed physical addresses
> onto 
>  
> I would not do this. Do you really want to expose hardware registers
> directly to the rest of the world via 
> firewire ? 
>  
> Maybe you can describe a bit more what you want to do. I'd suggest setting
> up some arm areas, and the 
> associated handlers should be responsible to receive the data which you
> write there. 

Well, I am designing sort of cross between digital video camera and analog data
acquisition interface for biological research. The board has an embedded
processor running linux but the actual task of data acquisition and streaming
is controlled by fpga. The acquisition parameters are set up by user on desktop
and are fed to fpga through set of memory mapped registers and sram memory. I
can not see what could be wrong with directly exposing these to software
running on desktop. Well, directly is still through the arm area handlers. But
having read buffers in kernel memory for such areas is not needed.

Vladimir

__________________________________
Do you Yahoo!?
Yahoo! SiteBuilder - Free web site building tool. Try it!
http://webhosting.yahoo.com/ps/sb/



