From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: libiec61883 update
In-reply-to: <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
Message-id: <20040929001232.2faaf045.hugo@hugovil.com>
MIME-version: 1.0
References: <1093658780.8987.11.camel@localhost.localdomain>
 <20040924085304.0841987e.hvilleneuve@cvds.com>
 <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 29 07:44:09 2004
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 24 Sep 2004 11:56:50 -0400 (EDT)
<dan@dennedy.org> wrote:

> > 	I tried the new libiec61883 with local plugs, but I'm having problems
> > 	when registering the new plugs. I noticed that in the kernel ieee1394
> > 	source tree, there are certain plugs that are created by default.
> > 	Maybe it is the reason why the new plug registration fails. I will
> > 	look more into that.
> 
> I think this only happens when you are running the CMP module (required by
> the amdtp module). See if it is running, and if so, unload it and see if
> it now works. Thank you for the followup.

Hi Dan,

	I removed the CMP and AMDTP modules, and I can go further now in the plug registration process. I can see that message appear though: "Failed to get the oMPR plug for node...", and after that I get a segfault when the failover code tries to deallocate the isochronous channel (in the channel_modify function). I'm working on that segfault and I will keep you updated.

	Hugo.


------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------
-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



