From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <000f01c329b5$2f7fcd30$0a0345a8@wangzhi>
Subject: Re: Is a 1394-based wire connection between 2 Linux host feasible?
Message-ID: <24261.1054635086@www61.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  3 03:12:04 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> Hi, 
>     I have been think about a problem for several days. Is there a 
> solution for 2 Linux hosts with a 1394 adapter card on each connected to 
> one another through a wire? Each can send and receive packet to and from 
> the other through user space APIs. Note that the data transfer should be 
> reliable but without any TCP/IP protocol involved in. 
>     Anybody could help me? 
 
You could implement a server side app, which maps an memory area for writing
by others and which 
catches the arm events. Then you can simply write the data using
raw1394_write() to the other host. 
 
Bye 
Alex 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!




