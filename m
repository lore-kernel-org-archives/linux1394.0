From: Andre Eisenbach <andre@eisenbach.com>
Subject: Re: 2.64+ Firewire sbp2 problem - Was: [2.6.7-mm1] Firewire sbp2 problem
References: <200406210125.23577.andre@eisenbach.com> <200406211702.14960.andre@eisenbach.com> <20040622000638.GA29346@phunnypharm.org>
In-Reply-To: <20040622000638.GA29346@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200406211806.36544.andre@eisenbach.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 21 18:08:05 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, linux-acpi@intel.com

> Are you sure you did a clean before recompiling those?

Apparently not ;).
After I recompiled 2.6.3 with the drivers/ieee1394 from 2.6.4 again (after a 
make clean), the hard drive was not recognized again.

> http://ftp.kernel.org/pub/linux/kernel/v2.6/testing/patch-2.6.3-rc1.bz2
>
> -rc 2,3,4 are also there. You can apply this patch directly to 2.6.3
> (you'll have to patch -R before applying -rc2 and such).

Ok, either I am confused (most likely) or you are... Since the problem occured 
AFTER 2.6.3 final was released, testing 2.6.3-rc1 etc would not help any. Am 
I correct?

I did test 2.6.4-rc1 and it did not work.

If the sbp2 revision number is any help, here is the rundown of what I tested:

Kernel 2.6.3     - sbp2 rev 1096   PASS
Kernel 2.6.4-rc1 - sbp2 rev 1144   FAIL
Kernel 2.6.4     - sbp2 rev 1170   FAIL

Thanks for all your help!

Cheers,
   Andre



