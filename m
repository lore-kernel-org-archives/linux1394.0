Date: Thu, 27 Mar 2008 19:28:55 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: firecontrol/gscanbus and juju stack
Message-ID: <20080327182855.GB24284@frolo.macqel>
References: <20080326151015.GA11176@frolo.macqel>
	<1206547929.30211.5.camel@pisces.mit.edu>
	<47EA8C4E.8090800@s5r6.in-berlin.de>
	<20080327091613.GA31500@frolo.macqel>
	<47EB842B.1070100@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <47EB842B.1070100@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Hi Stephan, Jarod and David,

On Thu, Mar 27, 2008 at 12:25:31PM +0100, Stefan Richter wrote:
> Philippe De Muyter wrote:
> > 	configure.ac:11: error: possibly undefined macro: AC_PROG_LIBTOOL
> > 	      If this token and others are legitimate, please use m4_pattern_allow.
> > 	      See the Autoconf documentation.
> > 	autoreconf: /usr/bin/autoconf failed with exit status: 1
> > 	configure: error: cannot find install-sh or install.sh in "." "./.." "./../.."
> > 
> > Is the autoconf version in opensuse-10.3 (autoconf-2.61-47) already too
> > old for libraw1394 ?
> 
> Others may know something about it.  (I'm clueless about userspace.)
> Perhaps you need another package.  automake?

Good guess.  Actually the libtool package was missing.  But I discovered
it only while trying :
	rpmbuild --rebuild libraw1394-1.3.0-3.fc8.src.rpm
	...
	error: Failed build dependencies:
        libtool is needed by libraw1394-1.3.0-3.i586

This message I understand, not like the one above.

I have not yet tested my new libraw1394.  I will report later.

Philippe



