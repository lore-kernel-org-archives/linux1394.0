From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <17928.1071586293@www52.gmx.net>
Subject: Re: loop_iterate and pthreads
Message-ID: <23695.1071586345@www52.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 16 06:53:02 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Matthias,  
  
You wrote:  
...   
> My custom lib crashed somewhere else. It was a bug in my calculations and 

> this destroyed my thread -> the fd gots lost and the program crashed at  
> loop_iterate(). It was pretty hard to find. I probably fell over the  
> pthread GDB bug  
> is this case too.   
  
Yeah, nothing beats printf-debugging ;-)  
  
Nice that you finally got it working.  
  
Bye  
Alex  
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Neu: Preissenkung für MMS und FreeMMS! http://www.gmx.net





