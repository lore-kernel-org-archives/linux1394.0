Message-ID: <3EC485F0.BE8C5185@emt.iis.fhg.de>
From: Joachim Deguara <dga@emt.iis.fhg.de>
MIME-Version: 1.0
Subject: Re: Dual buffer mode
References: <1053020457.7638.5.camel@jeckle>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 15 23:36:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathew Spencer <Matthew.Spencer@eu.sony.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Hi Mathew,

Wow, I was just reading about dual-buffer the other day and thought that we need
an implementation in our driver! It should not be hard, just a new method to
write the DMA descriptors and a dualbuffer_task and _parse, right?

I can tell you that the Dead Event 8 is from a write error from 1394 chip to
host memory.  I had this problem with porting the 1394 to the SH4 processor.  It
lied in bad data buffer address written into the DMA context.  One must make
sure that the pointers for the data buffer are DMA legit addresses.  

hope that helps
-joachim

Mathew Spencer wrote:
> 
> Hi all,
> 
> Has anyone out there had any success using Dual Buffer mode for
> isochronous packet reception?  I am using a TI TSB43AB23 but get a Dead
> Event 8 whenever I start the DMA context running.  Is there anything
> subtle that I'm missing?  (By the way, I have remembered to set
> ContextControl.dualBufferMode)
> 
> Regards,
> 
> Mat
> 
> *************************************************************************
> The information contained in this message or any of its
> attachments may be privileged and confidential and intended
> for the exclusive use of the addressee. If you are not the
> addressee any disclosure, reproduction, distribution or other
> dissemination or use of this communication is strictly prohibited
> *************************************************************************
> 
> -------------------------------------------------------
> Enterprise Linux Forum Conference & Expo, June 4-6, 2003, Santa Clara
> The only event dedicated to issues related to Linux enterprise solutions
> www.enterpriselinuxforum.com
> 
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Joachim Deguara				Email: dga@emt.iis.fhg.de
Fraunhofer IIS-AEMT			Phone: +49 3677/69-4851 
Helmholzring 1, 98693 Ilmenau, Germany	Fax:   +49 3677/69-4399



