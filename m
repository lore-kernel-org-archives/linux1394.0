Subject: Re: Call for patches
References: <20040401153735.GV13168@phunnypharm.org>
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
In-Reply-To: <20040401153735.GV13168@phunnypharm.org>
Message-ID: <orad1u8bdv.fsf@livre.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr  2 10:49:10 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

--=-=-=
Content-Type: text/plain

On Apr  1, 2004, Ben Collins <bcollins@debian.org> wrote:

> Can I get people to resend patches to me that have not been merged in
> the repo? I've got some time to get things merged and sync with Linus
> again.

This patch is required for rootfs (on LVM on RAID1) on external
Firewire-connected hard disks.  Without it, the box hangs at shut down
because the khpsbpkt daemon thread is killed by killall5.  While at
that, I've arranged for the other ieee1394-related daemons to not be
killed either, but I don't know that killing the others has any
harmful effects.


--=-=-=
Content-Type: text/x-patch
Content-Disposition: inline; filename=ieee1394-no-sigterm.patch

--- drivers/ieee1394/ieee1394_core.c~	2004-03-07 15:29:26.000000000 -0300
+++ drivers/ieee1394/ieee1394_core.c	2004-03-08 19:50:00.000000000 -0300
@@ -1022,7 +1022,6 @@
 	unsigned long flags;
 
 	daemonize("khpsbpkt");
-	allow_signal(SIGTERM);
 
 	while (!down_interruptible(&khpsbpkt_sig)) {
 		spin_lock_irqsave(&khpsbpkt_lock, flags);

--- drivers/ieee1394/nodemgr.c~	2004-03-07 15:29:26.000000000 -0300
+++ drivers/ieee1394/nodemgr.c	2004-03-07 19:49:51.000000000 -0300
@@ -356,7 +356,6 @@
 {
 	/* No userlevel access needed */
 	daemonize("kfwrescan");
-	allow_signal(SIGTERM);
 
 	bus_rescan_devices(&ieee1394_bus_type);
 
@@ -1467,7 +1466,6 @@
 
 	/* No userlevel access needed */
 	daemonize(hi->daemon_name);
-	allow_signal(SIGTERM);
 
 	/* Setup our device-model entries */
 	nodemgr_create_host_dev_files(host);

--=-=-=
Content-Type: text/plain


-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}

--=-=-=--



