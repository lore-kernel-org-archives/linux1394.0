From: Ben Collins <bcollins@debian.org>
Subject: Re: Using libraw1394 with multi-threaded app
Message-ID: <20030611122638.GM4695@phunnypharm.org>
References: <1055252738.32205.208.camel@localhost> <24849.1055336519@www14.gmx.net>
Mime-Version: 1.0
In-Reply-To: <24849.1055336519@www14.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 11 06:27:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: a.neundorf-work@gmx.net
Cc: Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net

On Wed, Jun 11, 2003 at 03:01:59PM +0200, a.neundorf-work@gmx.net wrote:
> > Thanks, this appears to be a very good idea. I am trying to determine if 
> > there is anything else that might be a problem for reentrancy. As far as 
> > you know, is this all that you needed to make your application fully 
> > re-entrant with respect to libraw1394, or are there pending issues? 
>  
> I have two threads, one does a select() on the firewire-fd and then does 
> iterate_loop(), the other one calls from time to time raw1394_read/write(). 
> Sometimes the raw1394_read/write() calls hang and didn't terminate. I guess
> the 
> reason was that the answer was caught and handled in the other thread (which
> 
> select()s). 
>  
> Currently I'm using mutexes to work around this problem. Would using a 
> separate handle for each thread help ? The problem is that I would always
> first 
> have to find out in which thread I am. 

Sounds like a logic bug in your threads. You surely cannot have read
calls in more than one thread if you are also using a select. You need
to put your read handlers in one thread, and use the other thread for
writing...sounds like the best approach.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



