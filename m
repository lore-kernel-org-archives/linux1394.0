From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <1055252738.32205.208.camel@localhost>
Subject: Re: Using libraw1394 with multi-threaded app
Message-ID: <24849.1055336519@www14.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 11 06:03:02 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net

> Thanks, this appears to be a very good idea. I am trying to determine if 
> there is anything else that might be a problem for reentrancy. As far as 
> you know, is this all that you needed to make your application fully 
> re-entrant with respect to libraw1394, or are there pending issues? 
 
I have two threads, one does a select() on the firewire-fd and then does 
iterate_loop(), the other one calls from time to time raw1394_read/write(). 
Sometimes the raw1394_read/write() calls hang and didn't terminate. I guess
the 
reason was that the answer was caught and handled in the other thread (which

select()s). 
 
Currently I'm using mutexes to work around this problem. Would using a 
separate handle for each thread help ? The problem is that I would always
first 
have to find out in which thread I am. 
 
Bye 
Alex 
 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++
Bitte lächeln! Fotogalerie online mit GMX ohne eigene Homepage!




