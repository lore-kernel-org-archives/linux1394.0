From: Ben Collins <bcollins@debian.org>
Subject: Re: Dynamic ConfigROM Support
Message-ID: <20030529203846.GF30105@phunnypharm.org>
References: <1054242693.19130.117.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1054242693.19130.117.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 29 14:34:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

> What I'd like to know is does anybody have any problems with porting the
> librom1394 code to kernel space or would the generic IEEE 1212 support
> that Kristian started be the preferred route for kernel side dynamic
> ConfigROM support.
> 
> I think that porting librom1394 code to the kernel would be easier, but
> I think that it may not be as flexible as what Kristian was aiming for.

Two things:

1) Please create a branch (svn copy trunk branches/config-rom)
2) Since you're doing the work, you get to choose the route, but I'll
   leave you with my comments below.


IMO, a generic P1212 implementation is the best route. It serves more of
a purpose than our little world.

I initially envisioned a p1212 generator/parser. One that not only could
be used by drivers to insert unit directories, but also could be used by
nodemgr to read and parse remove config rom's and convert to a new
internal p1212 set of objects that were attached to the nodes and ud's
(sbp2 could surely use this).

The p1212 parser could take a callback for reading each config-rom
quadlet (which for nodemgr could be a hpsb_read(), and userspace could
be a call down to raw1394). I really think that p1212 could be so
generic that the source file could be used in userspace and ieee1394.o
unchanged.

I realize that getting config-rom working could be done a lot more
easily than what I'm asking, but I think what I am asking will pay off
in the end.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



