From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <20040424230638.65552.qmail@web40912.mail.yahoo.com>
Subject: Re: Which functions to use for iso transfers?
Message-ID: <29773.1082960077@www39.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 25 23:15:07 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Anders Andersson <molntapp@yahoo.se>
Cc: linux1394-devel@lists.sourceforge.net

... 
> Which are the "correct" functions to use for reading 
> isochronous data in libraw1394? I'm using Linux 2.4.20 
> and libraw1394 0.10.0. 
>  
> Should I use (A) 
>  
>         raw1394_set_iso_handler() 
>         raw1394_start_iso_rcv() 
>         raw1394_loop_iterate() 
>  
> or (B) 
>  
>         raw1394_iso_recv_init() 
>         raw1394_iso_recv_start() 
>         raw1394_loop_iterate() 
> ? 
>  
> B seems to be part of the "new ISO API" mentioned in 
> the libraw1394 sources. Is that the same as "rawiso" 
> which only works with Linux 2.6.x?  
 
Yes. 
 
> Or does B's 
> presence in libraw134-0.10.0.tar imply successful 
> backport and that it indeed works with Linux 2.4.x (x 
> may be large)? The docs are ...unclear... on this 
> subject.  :-) 
 
I'd suggest getting the most current ieee1394 sources from www.linux1394.org
 via the 
web svn interface from the 2.4 branch. Then it should work. 
 
Bye 
Alex 
 

-- 
"Sie haben neue Mails!" - Die GMX Toolbar informiert Sie beim Surfen!
Jetzt aktivieren unter http://www.gmx.net/info




