Subject: smartctl on sbp2-controlled disk panics
From: Alexandre Oliva <oliva@lsd.ic.unicamp.br>
Message-ID: <ord5tqewlr.fsf@livre.redhat.lsd.ic.unicamp.br>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 23 04:19:43 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I ran:

# smartctl -a /dev/sda  # typo, I meant hda

and my Athlon64 notebook running Fedora Core development froze
immediately.

The console log said:

drivers/ieee1394/sbp2.c:2678: spin_lock(drivers/scsi/hosts.c:<hex addr>) already locked by drivers/scsi/scsi.c/630


Line 2678 in this kernel source tree is the spin_lock_irqsave in:

        /*
         * Tell scsi stack that we're done with this command
         */
        spin_lock_irqsave(scsi_id->scsi_host->host_lock,flags);
        done (SCpnt);
        spin_unlock_irqrestore(scsi_id->scsi_host->host_lock,flags);


That's line 2682 in the svn tree revision 1273.

Hope this helps.

-- 
Alexandre Oliva             http://www.ic.unicamp.br/~oliva/
Red Hat Compiler Engineer   aoliva@{redhat.com, gcc.gnu.org}
Free Software Evangelist  oliva@{lsd.ic.unicamp.br, gnu.org}



