Message-ID: <47EBB57E.6000900@southpole.se>
Date: Thu, 27 Mar 2008 15:55:58 +0100
From: Jonas Bonn <jonas@southpole.se>
MIME-Version: 1.0
Subject: Re: [PATCH] [libraw1394] Check for EINTR in loop_iterate
References: <47EA5BA2.9020704@southpole.se>	
	<27dd34e60803261017y20684fa2idf158d29184dc902@mail.gmail.com>
	<1206559863.11034.6.camel@aries.csail.mit.edu>
In-Reply-To: <1206559863.11034.6.camel@aries.csail.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>, Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

> Jonas, I suspect if you add SA_RESTART to your sigaction() invocation,
> the problem will go away for you.

Just to add a bit more information here... we are spawning a child 
process via glib.  Glib does not set SA_RESTART in sigaction due to the 
fact that it restarts select() on some platforms (HP/UX apparently); it 
also uses sigaction() instead of signal() because on some platforms 
(Solaris, apparently) signal resets the handlers everytime a signal is 
caught.

The above is a bit moot for a Linux-only library, but as glib is almost 
a  "standard" platform in itself nowadays, it does not seem right that 
libraw1394 should bring it down.

Hope this is motivation enough to see why the patch is important.

/Jonas




