From: Ben Collins <ben.collins@ubuntu.com>
Subject: Re: patch for external build of linux1394 kernel modules
In-reply-to: <43B2B08B.2010002@joow.be>
Message-id: <1135881396.8223.1.camel@grayson>
MIME-version: 1.0
References: <43B2B08B.2010002@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 29 10:38:01 2005
Content-type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2005-12-28 at 16:34 +0100, Pieter Palmers wrote:
> I modified the Makefile in order to be able to build the linux1394 
> modules from outside the kernel tree. It works for external builds, but 
> I haven't got a kernel source tree set up here, so I cant test if it 
> breaks in-kernel compilation.
> 
> I am no makefile expert either so probably it is not very clean 
> (especially the oui.c stuff). But it compiles.
> 
> Can someone verify & check this? And maybe commit?

We can't put this in the kernel. For starters, the svn repo is no longer
used.

Secondly, to build out-of-tree with any modules just do:

cd module-dir
make -C /path/to/kernel/source O=`pwd`

It's that simple.

-- 
   Ben Collins <ben.collins@ubuntu.com>
   Developer
   Ubuntu Linux




