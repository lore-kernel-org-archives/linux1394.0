From: Manish Singh <manish.singh@oracle.com>
Subject: Re: Trivial patch: libraw1394
Message-ID: <20030717160221.GA25975@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <20030717021207.GB22718@ca-server1.us.oracle.com> <1058447479.1516.10.camel@dan>
Mime-Version: 1.0
In-Reply-To: <1058447479.1516.10.camel@dan>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 17 09:04:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Jul 17, 2003 at 09:11:19AM -0400, Dan Dennedy wrote:
> On Wed, 2003-07-16 at 22:12, Manish Singh wrote:
> > The following patch fixes src/Makefile.am in libraw1394 to actually build
> > version.c. There was trailing whitespace after the \ which confuses automake.
> 
> You've got to be f'n kidding me!?! Arrgh.

Yeah. That's automake for you. automake 1.7 will warn about this sort of
thing, and do the right thing anyway. I recommend using 1.7.x.
  
> > It's unfortunate this happened; the tests in libraw1394.m4 fail since
> > raw1394_get_libversion() isn't defined when version.c isn't built.
> 
> I was wondering why this test was failing.

config.log has the hints.
 
> > Ben, do you not use make dist and distcheck when doing releases? That catches
> > these sorts of things.
> 
> I use make dist, but what is distcheck? Also, it's been a long time
> since we've released a libraw1394. It was our old fearless leader
> Andreas Bombe who last released libraw1394. According to the patch, this
> error was introduced since the last release. Perhaps it was even me when
> merging in that new code.

distcheck makes a dist, tries to build it, run the test suite (if any),
then makes a dist again from that unpacked tree. It's an automated way of
checking whether a dist actually works.

-Manish



