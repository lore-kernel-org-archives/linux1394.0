From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.64+ Firewire sbp2 problem - Was: [2.6.7-mm1] Firewire sbp2 problem
Message-ID: <20040622032940.GB29346@phunnypharm.org>
References: <200406210125.23577.andre@eisenbach.com> <200406211702.14960.andre@eisenbach.com> <20040622000638.GA29346@phunnypharm.org> <200406211806.36544.andre@eisenbach.com>
Mime-Version: 1.0
In-Reply-To: <200406211806.36544.andre@eisenbach.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 21 20:59:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andre Eisenbach <andre@eisenbach.com>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

(taking linux-acpi off the Cc list since it isn't relevant there)

> Ok, either I am confused (most likely) or you are... Since the problem occured 
> AFTER 2.6.3 final was released, testing 2.6.3-rc1 etc would not help any. Am 
> I correct?

You are correct :)

> I did test 2.6.4-rc1 and it did not work.
> 
> If the sbp2 revision number is any help, here is the rundown of what I tested:
> 
> Kernel 2.6.3     - sbp2 rev 1096   PASS
> Kernel 2.6.4-rc1 - sbp2 rev 1144   FAIL
> Kernel 2.6.4     - sbp2 rev 1170   FAIL

That is helpful, thanks. Can you try using the sbp2.c from 2.6.3 in the
2.6.4-rc1 sources and rebuild?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



