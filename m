From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <19011571549.20031211220320@php-site.de>
Subject: Re: loop_iterate and pthreads
Message-ID: <17783.1071472441@www4.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 14 23:15:01 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias =?ISO-8859-1?Q?H=E4nel?= <matthias@php-site.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Matthias, 
 
> Hi Alex, 
...  
> He  or  she had exactly the same problem like me. Unfortunately, there 
> was  no response :( Today, I found if I am calling the thread from the 
> main  QT  thread (That's what IEEE1394diag does) it works. But if I am 
> using the button handler the raw_handle gets lost. I built a small 
> proggy without rawlib and my software design worked indeed :( It seems 
> to me there is a bug. But I cannot find one in libraw. The program 
> crashes at raw1394_loop_iterate(); 
>  
> yours 
> Matthias 
 
I'm using plain pthreads instead of QThread. 
First the stupid errors: all new objects you create (QThread,
raw1394_handle, 
...) in the slot connected to the button are created with new, i.e. they
still exist 
when the slots returns ? 
Do you select() before calling loop_iterate() ? 
Do you link to the multithreaded Qt (probably, I guess the other one doesn't

feature QThread) ? 
 
I'd suggest you create the QThread earlier, the thread main loop could look
like 
this 
 
while (1) 
{ 
   fd_set fds; 
   FD_ZERO(&fds); 
   FD_SET(raw1394_get_fd(theHandle), &fds); 
   struct timeval tv; 
   tv.tv_sec=1; 
   tv.tv_usec=0; 
   int res=select(raw1394_get_fd(theHandle)+1, fds, 0, 0, &tv); 
   if (res==1) 
      raw1394_loop_iterate(); 
} 
 
Bye 
Alex 
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Neu: Preissenkung für MMS und FreeMMS! http://www.gmx.net





