Message-ID: <3aa654a40704151734pc941680m74a29700ed9fb88b@mail.gmail.com>
Date: Sun, 15 Apr 2007 17:34:48 -0700
From: "Avuton Olrich" <avuton@gmail.com>
Subject: 2.6.20.7/sbp2 Cannot suspend to disk
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

Just for information, I got the following when trying to suspend after
hooking up my drive. From here on, I'll rmmod it prior to suspending.
If anything is needed, please let me know; but as I said, it's just
for information, it's not critical for me. Thanks!

http://avuton.googlepages.com/linux-2.6.20.7-config
http://avuton.googlepages.com/lspci-vvv.txt

Synchronizing SCSI cache for disk sda:
ieee1394: sbp2: sbp2util_notify_fetch_agent failed.
ieee1394: sbp2: aborting sbp2 command
sd 0:0:0:0:
        command: cdb[0]=0x35: 35 00 00 00 00 00 00 00 00 00
ieee1394: sbp2: hpsb_node_write failed.

ieee1394: sbp2: sbp2util_notify_fetch_agent failed.
ieee1394: sbp2: aborting sbp2 command
sd 0:0:0:0:
        command: cdb[0]=0x0: 00 00 00 00 00 00
ieee1394: sbp2: hpsb_node_write failed.

ieee1394: sbp2: reset requested
ieee1394: sbp2: generating sbp2 fetch agent reset
ieee1394: sbp2: hpsb_node_write failed.

ieee1394: sbp2: sbp2util_notify_fetch_agent failed.
Stopping tasks ... <6>ieee1394: sbp2: aborting sbp2 command
sd 0:0:0:0:
        command: cdb[0]=0x0: 00 00 00 00 00 00
ieee1394: sbp2: hpsb_node_write failed.

sd 0:0:0:0: scsi: Device offlined - not ready after error recovery
ieee1394: sbp2: sbp2util_notify_fetch_agent failed.

Stopping user space processes timed out after 20 seconds (1 tasks refusing to fr
eeze):
 rmmod
Restarting tasks ... <4> Strange, khubd not stopped
 Strange, kseriod not stopped
 Strange, pdflush not stopped
 Strange, pdflush not stopped
 Strange, kswapd0 not stopped
 Strange, xfslogd/0 not stopped
 Strange, xfsdatad/0 not stopped
 Strange, xfsbufd not stopped
 Strange, xfssyncd not stopped
 Strange, pccardd not stopped
 Strange, pccardd not stopped
 Strange, knodemgrd_0 not stopped
 Strange, rmmod not stopped
done.


-- 
avuton
--
 Anyone who quotes me in their sig is an idiot. -- Rusty Russell.



