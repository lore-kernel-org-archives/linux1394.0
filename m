Subject: Re: Trivial patch: libraw1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030717021207.GB22718@ca-server1.us.oracle.com>
References: <20030717021207.GB22718@ca-server1.us.oracle.com>
Message-Id: <1058447479.1516.10.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 17 06:13:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manish Singh <manish.singh@oracle.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2003-07-16 at 22:12, Manish Singh wrote:
> The following patch fixes src/Makefile.am in libraw1394 to actually build
> version.c. There was trailing whitespace after the \ which confuses automake.

You've got to be f'n kidding me!?! Arrgh.

> It's unfortunate this happened; the tests in libraw1394.m4 fail since
> raw1394_get_libversion() isn't defined when version.c isn't built.

I was wondering why this test was failing.

> Ben, do you not use make dist and distcheck when doing releases? That catches
> these sorts of things.

I use make dist, but what is distcheck? Also, it's been a long time
since we've released a libraw1394. It was our old fearless leader
Andreas Bombe who last released libraw1394. According to the patch, this
error was introduced since the last release. Perhaps it was even me when
merging in that new code.







