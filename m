From: Dan Christian <Daniel.A.Christian@NASA.gov>
Reply-To: Daniel.A.Christian@NASA.gov
Subject: Re: 2.4.21/962 build problem
References: <200306181620.37985.Daniel.A.Christian@NASA.gov> <20030618223207.GX542@hopper.phunnypharm.org>
In-Reply-To: <20030618223207.GX542@hopper.phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200306181705.29099.Daniel.A.Christian@NASA.gov>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 17:06:12 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Thanks,
  That, of course, makes it work much better.
-Dan

On Wednesday 18 June 2003 15:32, Ben Collins wrote:
> On Wed, Jun 18, 2003 at 04:20:37PM -0700, Dan Christian wrote:
> > I'm having some trouble building 2.4.21 using the nightly tarball
> > (revision 962).
> >
> > First of all the tarball seems to be missing Config.in.  So I used
> > the one from 2.4.21.  That lets "make oldconfig" work.
>
> You need branches/linux-2.4, not trunk.



