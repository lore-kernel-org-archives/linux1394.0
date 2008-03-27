Date: Thu, 27 Mar 2008 10:16:13 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: firecontrol/gscanbus and juju stack
Message-ID: <20080327091613.GA31500@frolo.macqel>
References: <20080326151015.GA11176@frolo.macqel>
	<1206547929.30211.5.camel@pisces.mit.edu>
	<47EA8C4E.8090800@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <47EA8C4E.8090800@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Hi David, Jarod and Stephan,

On Wed, Mar 26, 2008 at 06:47:58PM +0100, Stefan Richter wrote:
> > On Wed, 2008-03-26 at 16:10 +0100, Philippe De Muyter wrote:
> >> I have tried to test my fw323-GOF800repeaters-pgrdragonfly2 setup
> >> with the new stack.  From the kernel messages, that seems to work,
> >> but I would like to have firecontrol and gscanbus working.
> >> 
> >> I have recompiled ilibraw1394, firecontrol and gscanbus on the computer
> >> with the new stack compiled and running, but firecontrol and gscanbus
> >> keep saying when started :
> >> 
> >> 	couldn't get handle: No such file or directory
> >> 	This probably means that you don't have raw1394 support in the kernel
> >> 	or that you haven't loaded the raw1394 module.
> 
> I agree with David and Jarod that it looks a lot like a libraw1394
> without juju backend is still in place.  Alas it has to be decided at
> compile time which backend to use, and we urgently need to fix
> libraw1394 to transparently switch to the required backend at runtime.

I had downloaded the latest tarball versions of libdc1394 (2.0.1)
and libraw1394 (1.3.0).  While libdc1394 has the word juju in some files,
and that was enough for me to understand I had to use --with-juju-dir=,
libraw1394 does not contain the word juju.  I then concluded (incorrectly)
that nothing special was needed to have juju support.  I think a 1.3.1 version
with as only addition a pointer to the git site for juju-enabled libraw1394
would be helpfull for other testers.

Now, I have tried to install the juju-enabled libraw1394 on my opensuse 10.3
box, with the script found on the jujumigration page :

	git clone git://people.freedesktop.org/~krh/libraw1394
	cd libraw1394/
	git merge origin/juju
	autoreconf -fi
	./configure --with-juju-dir=/home/sav/linux-2.6.24/include

but it fails with :

	Initialized empty Git repository in /tmp/libraw1394/.git/
	remote: Generating pack...
	remote: Done counting 940 objects.
	remote: Deltifying 940 objects...
	  Indexing 940 objects...one
	 100% (940/940) done40) done
	remote: Total 940 (delta 651), reused 854 (delta 606)
	 100% (940/940) done
	Resolving 651 deltas...
	 100% (651/651) done

	Updating 1f1549c..8085c63

	Fast forward
	 Makefile.am        |    3 +-
	 configure.ac       |   22 +
	 juju/Makefile.am   |    8 +
	 juju/juju.h        |  141 +++++
	 juju/raw1394-iso.c |  522 +++++++++++++++++++
	 juju/raw1394.c     | 1441 ++++++++++++++++++++++++++++++++++++++++++++++++++++
	 tools/Makefile.am  |    2 +-
	 tools/testlibraw.c |   76 +++-
	 8 files changed, 2196 insertions(+), 19 deletions(-)
	 create mode 100644 juju/Makefile.am
	 create mode 100644 juju/juju.h
	 create mode 100644 juju/raw1394-iso.c
	 create mode 100644 juju/raw1394.c
	configure.ac:11: error: possibly undefined macro: AC_PROG_LIBTOOL
	      If this token and others are legitimate, please use m4_pattern_allow.
	      See the Autoconf documentation.
	autoreconf: /usr/bin/autoconf failed with exit status: 1
	configure: error: cannot find install-sh or install.sh in "." "./.." "./../.."

Is the autoconf version in opensuse-10.3 (autoconf-2.61-47) already too
old for libraw1394 ?

Philippe



