From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: New patch for libiec61883 (resources alloc + bug-fixing + cleaning)
In-reply-to: <1088869586.1532.18.camel@arch.dennedy.org>
Message-id: <20040703194928.310c3389.hugo@hugovil.com>
MIME-version: 1.0
References: <20040702221946.0cd72a5f.hugo@hugovil.com>
 <1088869586.1532.18.camel@arch.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  3 16:50:07 2004
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, 03 Jul 2004 11:46:26 -0400
Dan Dennedy <dan@dennedy.org> wrote:

> wow, that's a lot. give me some time to adequately review and test.

Take your time, I know it's a lot of changes :) I will have a look at local plug registering in <plug.c> in the meantime.

> There is code in libiec61883 to setup the local plugs, which I
> appropriated from my cvs version of libavc1394 and which has worked
> before for me. When I was working on my mpeg test program, I added the
> calls, but something in there was causing segfault, and since that was
> not the focus of my work at the time, I postponed the investigation.

I know this probably isn't the cause of your segfaults, but I noticed that there is a hardcoding of "-O2" optimization in <configure.ac>. This should probably be removed, the choice of using or not optimization being left to the user. I noticed the same thing in <configure.ac> of libraw1394.

	Hugo.
	

-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



