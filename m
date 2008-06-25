MIME-Version: 1.0
Message-ID: <e44f8569-169e-464c-b570-334787abbad2@default>
Date: Wed, 25 Jun 2008 02:32:01 -0700 (PDT)
From: BRUCE.CARTER@oracle.com
Subject: RE: Kernel panic on boot.
References: <69dbfb0e-e917-43dd-a3f9-26374df62db3@default
	48612401.2070202@s5r6.in-berlin.de>
	<c0d47426-0ce3-4e29-a32c-a23cc1c31a23@default
	48613F4C.2010404@s5r6.in-berlin.de
	ccc1abed-5056-45fd-b7c6-ff94d3c81506@default>
In-Reply-To: <ccc1abed-5056-45fd-b7c6-ff94d3c81506@default>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bruce.carter@oracle.com, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Firewire enthusiasts :-)

Thank you Stefan

I have applied the fixes from the link using method 1.
And recompiled the kernel.

This has fixed the problem

I cycled through 10 reboots and 10 shutdown -h now and the pressed the powe=
r button.=20
You need to check both because the shutdown will power the drive off so pos=
sibly different behaviour.
I seems rock solid.
The drive is detected very early in the boot (Message Assuming write throug=
h to /dev/sdc)
It is always enumerated as /dev/sdc whereas before if it did come up it was=
 likely to /dev/sdw or something like that because I have a stack of iSCSI =
drives.
Now as I always start the iSCSI daemon from rc.local to make sure the Firew=
ire drive was enumerated first you can imaging how long it was re-trying be=
fore.

I have tried this both single node up and running and also with the other n=
ode running, hence sharing the drive.

So far it's perfect.

I will try an get this information promulgated on Oracle's public websites =
(probably OTN)

If there is anything else I can do let me know.

Thank you very much.

Bruce



-----Original Message-----
From: BRUCE.CARTER@ORACLE.COM=20
Sent: 24 June 2008 19:47
To: Stefan Richter
Cc: linux1394-devel@lists.sourceforge.net
Subject: RE: Kernel panic on boot.

Thanks Stefan

I will try the patch and rebuild root.

Please give me till the weekend as I am out tomorrow.

Regards

Bruce=20

-----Original Message-----
From: Stefan Richter [mailto:stefanr@s5r6.in-berlin.de]
Sent: 24 June 2008 19:39
To: BRUCE.CARTER@ORACLE.COM
Cc: linux1394-devel@lists.sourceforge.net
Subject: Re: Kernel panic on boot.

BRUCE.CARTER@oracle.com wrote:
> Thanks Stefan for a very prompt and comprehensive reply.
> I will transfer the thread to the mail list.
> Oracle don't tamper with the kernel so the source should be a vanilla 2.6=
.18 kernel.
>=20
> So the source should be the same as Red Hat 5 Update 1.

The RHEL kernel differs from vanilla 2.6.18 by more than 1000 patches.=20
Some of these patches are quite huge combined patches.

But they don't have the IEEE 1394 subsystem patched except, for one patch w=
hich I saw in 2.6.18-53.1.14.el5 and 2.6.18-53.1.21.el5.  This patch is als=
o in mainline 2.6.19.

The function which according to your panic screen crashed, hpsb_get_tlabel,=
 has been changed in Linux 2.6.19 (and has been left unchanged since then).=
  But I do not remember any previous reports about such crashes.  The chang=
e was not a bug fix but an optimization (shrink a data structure of the dri=
vers) and to remove a usage of an in-kernel API which is slowly being phase=
d out (the semaphore API).

For the list:  Bruce sent me a screenshot of the kernel panic with the foll=
owing call trace:

(EIP is at hpsb_get_tlabel +0x61/0xf3, process knodemgrd) hpsb_alloc_packet=
 hpsb_make_writepacket hpsb_write hpsb_node_write sbp2_login_device sbp2_lo=
gout_device sbp2_update nodemgr_probe_ne nodemgr_host_thread query_current_=
values_with_pending_wait
nodemgr_host_thread
nodemgr_host_thread
kernel_thread_helper

The curious sequence of sbp2_logout_device--sbp2_login_device happens if th=
e the normal reconnect protocol after bus reset failed.  Such a failure can=
 happen easily if the drivers are not quick enough for the reconnect period=
.  So no problem there.

Hmm.  I now browsed the 2.6.18 sources and also compared with what we have =
now.  "tlabel"s =3D "transaction labels" are labels for each IEEE
1394 split transaction, to be able to tell to which request a response belo=
ngs.  No more than 64 labels can be in use at any give time.  The new code =
keeps track of these 64 labels by means of a bitmap with 64 flags.  The old=
 code uses that same bitmap _and_ also a counting semaphore.  This is redun=
dant, and hence the old code does not perform all checks on the bitmap whic=
h the new code performs.

Now, if counting semaphore and bitmap would get out of sync for some strang=
e reason, hpsb_get_tlabel in 2.6.18 will eventually crash.

But as I said, I don't remember any reports similar to yours.  So I find th=
is scenario of semaphore and bitmap being inconsistent rather unlikely.  (M=
aybe there have been reports and I forgot them, or they didn't contain the =
kernel panic message like yours.)

Anyway, there is obviously a chance that this crash will go away if you upd=
ate the IEEE 1394 drivers.  You could for example install a recent stable v=
anilla kernel.  Or you could patch and rebuild the Oracle Linux kernel with=
 ieee1394 backport patches which I used to maintain.

If you are interested in the latter, have a look at http://user.in-berlin.d=
e/~s5r6/linux1394/updates/.  I happen to have two patchkits for kernels whi=
ch should be very similar to the Oracle Linux
kernel:
http://user.in-berlin.de/~s5r6/linux1394/updates/discontinued/2.6.18-53.1.4=
.el5.centos.plus/
http://user.in-berlin.de/~s5r6/linux1394/updates/discontinued/2.6.18-8.1.15=
.el5.centos.plus/
I last updated them on December 23 2007.

Also, shortly ago somebody posted how to rebuild a CentOS kernel from
.src.rpm:  http://marc.info/?l=3Dlinux1394-user&m=3D121432635606228
After step 7 of this recipe, a combo patch from my site could be applied.  =
You can first test the patch command with the "--dry-run"=20
option to see if the patch is applicable to your kernel sources.
--
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--- -=3D=3D- =3D=3D---
http://arcgraph.de/sr/



