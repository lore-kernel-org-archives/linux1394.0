From: Ben Collins <bcollins@debian.org>
Subject: Re: csr1212 status
Message-ID: <20030618202802.GT542@hopper.phunnypharm.org>
References: <20030618041934.GM542@hopper.phunnypharm.org> <1055961041.6044.7069.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1055961041.6044.7069.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 14:37:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, Jun 18, 2003 at 11:30:37AM -0700, Steve Kinneberg wrote:
> On Tue, 2003-06-17 at 21:19, Ben Collins wrote:
> > So, I got some time to make csr1212 compile. I wanted to start working
> > on the code, but I have a pet peave about uncompilable code :)
> > 
> > Note, I have removed the endian bits in csr1212.h for now. I am going to
> > purge it. I really prefer the way that nodemgr's macros work.
> > 
> > In the end I would prefer that csr1212 have no notion of endianess. All
> > data that goes into it should be swapped already to native, and any data
> > that comes out of it should be swapped (if needed) from native to big
> > endian for the card.
> 
> Actually, I think the endian stuff will need to be in there, at least it
> does with how I think things will work.  If you have a different
> approach that you (or anyone else) thinks is better, I'm all ears.

I have a copy of the 1212 spec, and I see your point about the endian
stuff. That can be added back in. What we need to see about is making
sure that we have a way to swap for userspace in addition to kernel
space. You can see where I have started some macros for kernel/userspace
compatibility. Let's just add on there.

Also, I would like to keep printk's (or any output for that matter) out
of csr1212. Our return values should be enough. We also need to return
some csr1212.c specific things and translate those to standard return
codes or whatever (e.g. return CSR1212_ENOMEM instead of -ENOMEM).

That was part of the reason I went through the code yesterday was to see
about the user/kernel compatibility.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



