From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: firecontrol/gscanbus and juju stack
Date: Thu, 27 Mar 2008 10:14:26 -0400
References: <20080326151015.GA11176@frolo.macqel>
	<20080327091613.GA31500@frolo.macqel>
	<47EB842B.1070100@s5r6.in-berlin.de>
In-Reply-To: <47EB842B.1070100@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803271014.26489.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

On Thursday 27 March 2008 07:25:31 am Stefan Richter wrote:
> Philippe De Muyter wrote:
> > I had downloaded the latest tarball versions of libdc1394 (2.0.1)
> > and libraw1394 (1.3.0).  While libdc1394 has the word juju in some files,
> > and that was enough for me to understand I had to use --with-juju-dir=,
> > libraw1394 does not contain the word juju.
>
> Upstream libraw1394 does not contain any juju support at all.  Alas.
>
> It's our fault.  Or my fault, or whatever.
>
> As you lerned the hard way, there are merely Kristian's git repo and
> Fedora's RPM (and probably Fedora's SRPM which may exist somewhere)
> which have additional code for the new drivers.

This should work, if nothing else:

http://download.fedora.redhat.com/pub/fedora/linux/releases/8/Fedora/source/SRPMS/libraw1394-1.3.0-3.fc8.src.rpm

Anonymous cvs checkout of any Fedora bits is also available:

http://fedoraproject.org/wiki/UsingCvs

Basically, just:

CVSROOT=:pserver:anonymous@cvs.fedoraproject.org:/cvs/pkgs
cvs co libraw1394

> It's a shame.
>
> (Perhaps I should have stopped working on bugs at some point and worked
> on mainline libraw1394 juju support instead, with an eventual official
> release...)

I might be able to work on it soonish myself. Any thoughts on how best to 
tackle the problem?

> > 	configure.ac:11: error: possibly undefined macro: AC_PROG_LIBTOOL
> > 	      If this token and others are legitimate, please use
> > m4_pattern_allow. See the Autoconf documentation.
> > 	autoreconf: /usr/bin/autoconf failed with exit status: 1
> > 	configure: error: cannot find install-sh or install.sh in "." "./.."
> > "./../.."
> >
> > Is the autoconf version in opensuse-10.3 (autoconf-2.61-47) already too
> > old for libraw1394 ?
>
> Others may know something about it.  (I'm clueless about userspace.)
> Perhaps you need another package.  automake?

Kristian patched up the Fedora package initially, I then forward-ported the 
bits to libraw1394 1.3.0 and fixed a problem or two, but it Just Builds from 
the RPM, assuming its BuildRequires are satisfied...

-- 
Jarod Wilson
jwilson@redhat.com



