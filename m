Message-ID: <3E423D5F.3AEFB24F@emt.iis.fhg.de>
From: Joachim Deguara <dga@emt.iis.fhg.de>
MIME-Version: 1.0
Subject: Re: eth1394 goes down a lot
References: <F467qzdqWZ5xIK8Vs4z00011c48@hotmail.com> <20030206072628.GD523@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  6 02:50:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-devel@lists.sourceforge.net

I get the same problems when using the trunk driver.  I want to debug it
but it seams like an odd thing to debug.  As I have noticed it goes down
after a stretch of idleness (meaning an hour of no use and one has to
take it down and bring back up again). Ben, how would you suggest to
debug such a problem? Its no program thats crashing it, ...its nothing
that crashes it.

-joachim

Ben Collins wrote:
> 
> On Wed, Feb 05, 2003 at 10:24:25PM -0600, David Cougle wrote:
> > ok, i have direct connect and internet sharing working through eth1394 now,
> > w/2.4.20
> >
> > unfortunately, it seems to go down a lot, so i have to ifconfig eth1 down,
> > rmmod eth1394, ifconfig eth1 up, ifup eth1... sometimes on one computer,
> > sometimes on the other, or sometimes on both.
> >
> > any ideas?
> 
> Yeah. Read the eth1394 help in the config. It is _VERY_ experimental.
> Don't expect it to work very well. If you want to help out with that
> problem, be prepared to do some coding.
> 
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
> 
> -------------------------------------------------------
> This SF.NET email is sponsored by:
> SourceForge Enterprise Edition + IBM + LinuxWorld = Something 2 See!
> http://www.vasoftware.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Joachim Deguara				Email: dga@emt.iis.fhg.de
Fraunhofer IIS-AEMT			Phone: +49 3677/669-4022 
Helmholzring 1, 98693 Ilmenau, Germany	Fax:   +49 3677/669-4024



