Date: Fri, 18 Jul 2008 22:29:45 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: problem with cable box after update from Gutsy to Hardy (was Re:
	libraw1394 2.0.0)
In-Reply-To: <27dd34e60807181251h7c3d7f98r55b4fd9f7a036341@mail.gmail.com>
Message-ID: <tkrat.95aa8db66624eba8@s5r6.in-berlin.de>
References: <27dd34e60807180227p447d8231y54d1f5274a502659@mail.gmail.com>
	<48807E46.5070609@s5r6.in-berlin.de>
	<1216389601.31402.43.camel@sxpert.obs.ujf-grenoble.fr>
	<1216409343.2970.16.camel@godzilla>
	<27dd34e60807181251h7c3d7f98r55b4fd9f7a036341@mail.gmail.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Linux_1394 <linux1394-user@lists.sourceforge.net>, Norm Dressler <mlists@dressler.ca>

Dan Dennedy wrote:
> On Fri, Jul 18, 2008 at 12:29 PM, Norm Dressler <mlists@dressler.ca> wrote:
>> Would this cause my cable box to stop working after upgrading from gutsy to
>> hardy?  I can't seem to get it to move packets anymore.  Was working great
>> before the upgrade.
> 
> Hardy is using still using ieee1394, not firewire; so, no, your
> problem is not related to the subsystem and libraw1394 compatibility.

Hmm.  According to a quick web search, gutsy is based on kernel 2.6.22
and hardy on kernel 2.6.24.  I don't spot truly frightening changes to
the ieee1394 drivers between them.  Shortlog without eth1394, pcilynx,
sbp2:

$ git shortlog v2.6.22..v2.6.24 drivers/ieee1394/[a-df-oq-rv-z]*.[ch]

Adrian Bunk (1):
      ieee1394: ieee1394_transactions.c: remove dead code

Al Viro (2):
      ieee1394: forgotten dereference...
      raw1394 __user annotation

Jens Axboe (3):
      [SG] Update drivers to use sg helpers
      SG: Change sg_set_page() to take length and offset argument
      ieee1394: iso and async streams: s/g list fix

Kay Sievers (2):
      ieee1394: convert ieee1394 from "struct class_device" to "struct device"
      Driver core: change add_uevent_var to use a struct

Matthias Kaehlcke (1):
      ieee1394: ieee1394_core.c: use DEFINE_SPINLOCK for spinlock definition

Petr Vandrovec (3):
      ieee1394: raw1394: Fix read() for 32bit userland on 64bit kernel
      ieee1394: raw1394: Fix write() for 32bit userland on 64bit kernel
      ieee1394: raw1394: Add ioctl() for 32bit userland on 64bit kernel

Rafael J. Wysocki (1):
      Freezer: make kernel threads nonfreezable by default

Ralf Baechle (1):
      Fix breakage after SG cleanups

Satyam Sharma (1):
      ieee1394: Fix kthread stopping in nodemgr_host_thread

Stefan Richter (10):
      ieee1394: ohci1394: remove dead CONFIG variable
      ieee1394: add comments in struct hpsb_packet
      ieee1394: raw1394: Add ioctl() for 32bit userland on 64bit kernel, amendment
      ieee1394: raw1394: fix a 32/64-bits compat fix
      ieee1394: nodemgr: parallelize between several hosts
      ieee1394: first minimal NUMA awareness
      ieee1394: remove old isochronous ABI
      ieee1394: ohci1394: fix initialization if built non-modular
      ieee1394: nodemgr: fix leak of struct csr1212_keyval
      ieee1394: csr1212: proper refcounting


Or wait...  Norm, you didn't perhaps use an application which accesses
the dinosaur 1st generation isochronous interface of raw1394?  (This has
been long replaced by another isochronous interface in raw1394.)

At this point, a listing of applications used, error messages from the
applications, which kernel modules are loaded, and kernel log messages
from the 1394 drivers (at boot, when the device is recognized --- or
not, and when the application is started) would be useful to proceed. Or
did you already file a report somewhere?
-- 
Stefan Richter
-=====-==--- -=== =--=-
http://arcgraph.de/sr/




