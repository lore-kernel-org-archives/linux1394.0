From: =?ISO-8859-1?Q?=22Matthias_H=E4nel=22?= <t-stop@gmx.net>
MIME-Version: 1.0
References: <17783.1071472441@www4.gmx.net>
Subject: Re: loop_iterate and pthreads
Message-ID: <25055.1071482159@www27.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 15 01:57:01 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Alex,

Thanx you for your reply.

> I'm using plain pthreads instead of QThread. 
> First the stupid errors: all new objects you create (QThread,
> raw1394_handle, 
> ...) in the slot connected to the button are created with new, i.e. they
> still exist when the slots returns ? 
Actualy, I am using pthreads for the worker thread. All Object are created
dynamically ;)
and allocate their memory otherwise it couldn't work at all (with my console
based application
the my library [that uses libraw] works). I know, it sounds like that but I
took care of these programming mistakes.

> Do you select() before calling loop_iterate() ? 
I tried this after your Mail. There's no change.

> Do you link to the multithreaded Qt (probably, I guess the other one
> doesn't feature QThread) ? 
I did, but as I said I don't use QThread. 
The QT-Program polls every 50ms for a new buffer. The library aswers this
request
and library is running the pthread with the loop_iterate and the select.

> while (1) 
> { 
>    fd_set fds; 
>    FD_ZERO(&fds); 
>    FD_SET(raw1394_get_fd(theHandle), &fds); 
>    struct timeval tv; 
>    tv.tv_sec=1; 
>    tv.tv_usec=0; 
>    int res=select(raw1394_get_fd(theHandle)+1, fds, 0, 0, &tv); 
>    if (res==1) 
>       raw1394_loop_iterate(); 
> } 
Thank you for the code. It's neat.

What I can tell right now is that the QT is puzzled by the file descriptor
operation in loop_iterate()
but I don't know why. In the next step I'll try to call the fd inside the QT
main loop. This is not a very clean solution for this problem :(

Thank you.
Matthias





