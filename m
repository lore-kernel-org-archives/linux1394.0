From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <1618.10.0.0.66.1097181655.squirrel@10.0.0.66>
Subject: Re: How to have a timeout of loop_iterate?
Message-ID: <11351.1097216498@www2.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct  7 23:25:53 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brian Wagener <brian@forceconstant.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi Brian, 
 
> I see in the docs for .9 that there was a loop_iterate_timeout, but it is 
> not there anymore.  If it was removed, how can I achive this 
> functionality?  I need it because I am using ARM to read data recevied 
> >from another firewire node which requires me to call loop_iterate 
> continuously so I can be notified when something is written.  But without 
> a timeout I cannot quit the application because loop_iterate will always 
> be blocking. 
> Thanks, 
> brian 
 
maybe I don't understand correctly. 
Do you use select() on the filedescriptor returned by libraw1394 ? 
With select() you can have a timeout and call loop_iterate() only if
something 
happened. 
 
Bye 
Alex 
 

-- 
GMX ProMail mit bestem Virenschutz http://www.gmx.net/de/go/mail
+++ Empfehlung der Redaktion +++ Internet Professionell 10/04 +++




