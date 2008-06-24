Message-ID: <48613F4C.2010404@s5r6.in-berlin.de>
Date: Tue, 24 Jun 2008 20:39:08 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Kernel panic on boot.
References: <69dbfb0e-e917-43dd-a3f9-26374df62db3@default	48612401.2070202@s5r6.in-berlin.de>
	<c0d47426-0ce3-4e29-a32c-a23cc1c31a23@default>
In-Reply-To: <c0d47426-0ce3-4e29-a32c-a23cc1c31a23@default>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: BRUCE.CARTER@oracle.com
Cc: linux1394-devel@lists.sourceforge.net

BRUCE.CARTER@oracle.com wrote:
> Thanks Stefan for a very prompt and comprehensive reply.
> I will transfer the thread to the mail list.
> Oracle don't tamper with the kernel so the source should be a vanilla 2.6.18 kernel.
> 
> So the source should be the same as Red Hat 5 Update 1.

The RHEL kernel differs from vanilla 2.6.18 by more than 1000 patches. 
Some of these patches are quite huge combined patches.

But they don't have the IEEE 1394 subsystem patched except, for one 
patch which I saw in 2.6.18-53.1.14.el5 and 2.6.18-53.1.21.el5.  This 
patch is also in mainline 2.6.19.

The function which according to your panic screen crashed, 
hpsb_get_tlabel, has been changed in Linux 2.6.19 (and has been left 
unchanged since then).  But I do not remember any previous reports about 
such crashes.  The change was not a bug fix but an optimization (shrink 
a data structure of the drivers) and to remove a usage of an in-kernel 
API which is slowly being phased out (the semaphore API).

For the list:  Bruce sent me a screenshot of the kernel panic with the 
following call trace:

(EIP is at hpsb_get_tlabel +0x61/0xf3, process knodemgrd)
hpsb_alloc_packet
hpsb_make_writepacket
hpsb_write
hpsb_node_write
sbp2_login_device
sbp2_logout_device
sbp2_update
nodemgr_probe_ne
nodemgr_host_thread
query_current_values_with_pending_wait
nodemgr_host_thread
nodemgr_host_thread
kernel_thread_helper

The curious sequence of sbp2_logout_device--sbp2_login_device happens if 
the the normal reconnect protocol after bus reset failed.  Such a 
failure can happen easily if the drivers are not quick enough for the 
reconnect period.  So no problem there.

Hmm.  I now browsed the 2.6.18 sources and also compared with what we 
have now.  "tlabel"s = "transaction labels" are labels for each IEEE 
1394 split transaction, to be able to tell to which request a response 
belongs.  No more than 64 labels can be in use at any give time.  The 
new code keeps track of these 64 labels by means of a bitmap with 64 
flags.  The old code uses that same bitmap _and_ also a counting 
semaphore.  This is redundant, and hence the old code does not perform 
all checks on the bitmap which the new code performs.

Now, if counting semaphore and bitmap would get out of sync for some 
strange reason, hpsb_get_tlabel in 2.6.18 will eventually crash.

But as I said, I don't remember any reports similar to yours.  So I find 
this scenario of semaphore and bitmap being inconsistent rather 
unlikely.  (Maybe there have been reports and I forgot them, or they 
didn't contain the kernel panic message like yours.)

Anyway, there is obviously a chance that this crash will go away if you 
update the IEEE 1394 drivers.  You could for example install a recent 
stable vanilla kernel.  Or you could patch and rebuild the Oracle Linux 
kernel with ieee1394 backport patches which I used to maintain.

If you are interested in the latter, have a look at 
http://user.in-berlin.de/~s5r6/linux1394/updates/.  I happen to have two 
patchkits for kernels which should be very similar to the Oracle Linux 
kernel:
http://user.in-berlin.de/~s5r6/linux1394/updates/discontinued/2.6.18-53.1.4.el5.centos.plus/
http://user.in-berlin.de/~s5r6/linux1394/updates/discontinued/2.6.18-8.1.15.el5.centos.plus/
I last updated them on December 23 2007.

Also, shortly ago somebody posted how to rebuild a CentOS kernel from 
.src.rpm:  http://marc.info/?l=linux1394-user&m=121432635606228
After step 7 of this recipe, a combo patch from my site could be 
applied.  You can first test the patch command with the "--dry-run" 
option to see if the patch is applicable to your kernel sources.
-- 
Stefan Richter
-=====-==--- -==- ==---
http://arcgraph.de/sr/



