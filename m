From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [patch 2/2] sbp2: fix hang on unload
Message-ID: <20050224004022.GV1111@conscoop.ottawa.on.ca>
References: <200502230958.j1N9wcMA020943@shell0.pdx.osdl.net> <20050223220134.GR1111@conscoop.ottawa.on.ca> <20050223145646.460c15c3.akpm@osdl.org> <20050223233607.GU1111@conscoop.ottawa.on.ca> <421D1BB5.1000901@dennedy.org>
Mime-Version: 1.0
In-Reply-To: <421D1BB5.1000901@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 23 16:42:56 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Andrew Morton <akpm@osdl.org>, hugang@soulinfo.com, linux1394-devel@lists.sourceforge.net

On Wed, Feb 23, 2005 at 07:11:33PM -0500, Dan Dennedy wrote:

<snip>

> >couldn't even reproduce Parag's raw1394 bug.  Accepting a fix for
> >something that may not even be a problem seems unwise.
> 
> I also reproduce the raw1394 hang, and the patch is applied to my 
> working copy, and it did fix it. svn was down late last week, so I was 
> unable to commit it. I see now Jody has commit access, which is cool.

I committed the raw1394 patch.  Good that you could reproduce it.  If
you have the time, could you remove the patch and add some printk()s or
something to try and determine why it hangs when things are done in the
"wrong" order?

Thanks,
Jody



