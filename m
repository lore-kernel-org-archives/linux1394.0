From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <CBB7C396-F7A4-4E9E-B29D-037CAB4A7AD4@key.net>
Subject: Re: raw1394_iso_recv_flush()
Message-ID: <2226.1139990146@www024.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 14 23:56:03 2006
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <TGriggs@key.net>
Cc: linux1394-devel@lists.sourceforge.net

Hi, 
 
> Von: Travis Griggs <TGriggs@key.net> 
>  
> Couple of questions: 
>  
> 1) Has anyone used epoll with a 1394 fd? 
 
I don't know. 
 
> 2) When is the correct time to call raw1394_iso_recv_flush()? Before   
> or after a poll/select/epoll? 
 
I use it for receiving single images over the iso channel. If I didn't 
get all packets I call recv_flush() after a timeout at the end of the 
image.  
But I'm still using 2.6.5 here. 
 
> 3) Has anyone actually ever used this call?  
 
Regularly. 
 
Bye 
Alex 
 

-- 
10 GB Mailbox, 100 FreeSMS/Monat http://www.gmx.net/de/go/topmail
+++ GMX - die erste Adresse für Mail, Message, More +++



