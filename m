From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <3FCFB870.4090403@ict.tuwien.ac.at>
Subject: Re: ISO rx modes patch breaks backwards compatibility
Message-ID: <19439.1070607136@www13.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  4 22:53:01 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Alexander Neundorf wrote: 
> >>on how to write an app that will work with kernels both before and  
> >>after this patch goes in?  
> >>  
> > I'm afraid there's no way around it.  
>  
> In fact there would be a way around. The raw1394 module has a version  
> number number identifying the version of the kernel-userspace API.  
> Unfortunately this version number was never increased during the last  
> releases of linux1394 and libraw1394. 
... 
> To solve the problem for the future, I would propose that we define  
> version 4 as the protocol used in Linux 2.4.23 (i.e. the latest released  
> stable kernel) and increase it whenever there is any change in the  
> kernel-user API. Since we already had such change, we should immediately  
> increase RAW1394_KERNELAPI_VERSION to 5 in trunk. 
> We still have the problem, that libraw1394 cannot distinguish between 
> the drivers in Linux 2.4.0 to 2.4.23 (although they support different  
> features like ARM and rawiso), but we can fix this for future versions. 
 
IMHO this sounds very good. 
So I'd say increase to 5 immediately, which will still leave the original
problem 
but be safe for the future. 
 
Bye 
Alex 
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Neu: Preissenkung für MMS und FreeMMS! http://www.gmx.net





