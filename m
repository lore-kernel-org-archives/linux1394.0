From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <4266E912.9090209@s5r6.in-berlin.de>
Subject: Re: [2.6 patch] drivers/ieee1394/: remove unneeded EXPORT_SYMBOL's
Message-ID: <16740.1114064267@www42.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 20 23:18:36 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Adrian Bunk wrote: 
> > On Wed, Apr 20, 2005 at 04:32:24PM -0400, Dan Dennedy wrote: 
> >>Based upon my experience of several years on this project there is 
only 
> >>one external kernel module project we need to consider because that 
> >>developer has been involved and voiced requirements. That is Arne 
> >>Caspari's (The Imaging Source) DFG/1394 driver.  
> >  
> > The ideal solution would be to get this driver included in the 
kernel. 
> > Are there any reasons against including it? 
>  
> Arne stated his reasons: 
http://marc.theaimsgroup.com/?m=110361846312128 
> (BTW, does Arne have commit access to the linux1394 repo yet?) 
>  
 
I can understand Arnes reasoning very well. 
Basically their device will be supported as long as it doesn't require 
too much work. I guess there is a limited amount of "linux-people" in his 
workplace. If he has to tell them "from 2.6.11 to 2.6.12 the kernel API 
changed" they will disregard linux as something unreliable. 
I don't think we can afford this in the current situation, for the image 
of the kernel as a whole. 
 
Alex 
 

-- 
+++ NEU: GMX DSL_Flatrate! Schon ab 14,99 EUR/Monat! +++

GMX Garantie: Surfen ohne Tempo-Limit! http://www.gmx.net/de/go/dsl



