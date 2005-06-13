Subject: sbp2 slab corruption
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
Message-ID: <orhdg161i0.fsf@livre.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 13 20:53:03 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

--=-=-=
Content-Type: text/plain

Sorry for taking so long to post this patch.  I fixed this bug just
before two weeks in which I've been mostly away and disconnected.

This fixed a problem that showed up in the Fedora development tree a
few weeks before the Fedora Core 4 release, initially as slab
corruption, later as hard crashes on boot up, when slab debugging
was disabled for the release.  More details on the history at
https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=158424

The problem is caused by sbp2's use of scsi_host->hostdata[0] to hold
a scsi_id, without explicitly requesting space for it.  Since hostdata
is declared as a zero-sized array, we don't get any such space by
default, so it must be explicitly requested.  The patch below
implements just that.

Signed-off-by: Alexandre Oliva <aoliva@redhat.com>


--=-=-=
Content-Type: text/x-patch
Content-Disposition: inline;
  filename=firewire-scsi-host-slab-corruption.patch

--- drivers/ieee1394/sbp2.c~	2005-05-29 14:00:06.000000000 -0300
+++ drivers/ieee1394/sbp2.c	2005-05-29 20:04:07.000000000 -0300
@@ -745,7 +745,8 @@
 	list_add_tail(&scsi_id->scsi_list, &hi->scsi_ids);
 
 	/* Register our host with the SCSI stack. */
-	scsi_host = scsi_host_alloc(&scsi_driver_template, 0);
+	scsi_host = scsi_host_alloc(&scsi_driver_template,
+				    sizeof (unsigned long));
 	if (!scsi_host) {
 		SBP2_ERR("failed to register scsi host");
 		goto failed_alloc;

--=-=-=
Content-Type: text/plain


-- 
Alexandre Oliva         http://www.lsd.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}

--=-=-=--



