From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <25055.1071482159@www27.gmx.net>
Subject: Re: loop_iterate and pthreads
Message-ID: <15589.1071489008@www4.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 15 03:51:01 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?=22Matthias_H=E4nel=22?= <t-stop@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

... 
> What I can tell right now is that the QT is puzzled by the file descriptor

> operation in loop_iterate() 
> but I don't know why. In the next step I'll try to call the fd inside the 
> QT main loop. This is not a very clean solution for this problem :( 
 
IMHO using a QSocketNotifier for the fd is nicer than using a thread, since
you 
don't have to use an extra thread ;-) 
 
Is there a possibility that somehow raw1394_loop_iterate() uses a wrong fd, 
because it thinks it's the /dev/raw1394 fd, although it is somehow another
fd 
which is used by Qt (stdin, stdout, stderr, maybe X, anything else ?) 
 
Do you define -D_REENTRANT ? 
And you link to -lqt-mt ? 
 
Btw. "QT" is QuickTime, "Qt" is Qt ;-) 
 
Bye 
Alex 
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More +++
Neu: Preissenkung für MMS und FreeMMS! http://www.gmx.net





