From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <21363.1081437604@www42.gmx.net>
Subject: Re: kernel oops in 2.4 branch
Message-ID: <17161.1083047449@www41.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 23:31:17 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

... 
> While doing "find / -name blah" and in parallel plugging the device in and

> out, I got another oops in  
> kjournald (I use ext3), with the last two call trace addresses c01582e6 
> and c0111376. Here I get:  
>   
> root@linux:/home/alex# ksyms -m -a|grep c015[78]  
> c0158808  journal_recover  
> c015709c  journal_flushpage  
>   
> Hmmm. How do I go on from here ?  
>   
> Thanks  
> Alex  
 
Ok, I finally updated to kernel 2.6.5 and now it seems to work reliable
again :-) 
 
Bye 
Alex 
 

-- 
"Sie haben neue Mails!" - Die GMX Toolbar informiert Sie beim Surfen!
Jetzt aktivieren unter http://www.gmx.net/info




