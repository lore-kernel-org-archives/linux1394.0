Message-ID: <47EB842B.1070100@s5r6.in-berlin.de>
Date: Thu, 27 Mar 2008 12:25:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firecontrol/gscanbus and juju stack
References: <20080326151015.GA11176@frolo.macqel>
	<1206547929.30211.5.camel@pisces.mit.edu>
	<47EA8C4E.8090800@s5r6.in-berlin.de>
	<20080327091613.GA31500@frolo.macqel>
In-Reply-To: <20080327091613.GA31500@frolo.macqel>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe De Muyter <phdm@localhost>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Philippe De Muyter wrote:
> I had downloaded the latest tarball versions of libdc1394 (2.0.1)
> and libraw1394 (1.3.0).  While libdc1394 has the word juju in some files,
> and that was enough for me to understand I had to use --with-juju-dir=,
> libraw1394 does not contain the word juju.

Upstream libraw1394 does not contain any juju support at all.  Alas.

It's our fault.  Or my fault, or whatever.

As you lerned the hard way, there are merely Kristian's git repo and
Fedora's RPM (and probably Fedora's SRPM which may exist somewhere)
which have additional code for the new drivers.

It's a shame.

(Perhaps I should have stopped working on bugs at some point and worked
on mainline libraw1394 juju support instead, with an eventual official
release...)

> 	configure.ac:11: error: possibly undefined macro: AC_PROG_LIBTOOL
> 	      If this token and others are legitimate, please use m4_pattern_allow.
> 	      See the Autoconf documentation.
> 	autoreconf: /usr/bin/autoconf failed with exit status: 1
> 	configure: error: cannot find install-sh or install.sh in "." "./.." "./../.."
> 
> Is the autoconf version in opensuse-10.3 (autoconf-2.61-47) already too
> old for libraw1394 ?

Others may know something about it.  (I'm clueless about userspace.)
Perhaps you need another package.  automake?
-- 
Stefan Richter
-=====-==--- --== ==-==
http://arcgraph.de/sr/



