From: "James Goodwin" <jamesg@filanet.com>
Subject: RE: RFC: patch to change sbp2's default scsi behavior
Message-ID: <OLEAJILPACPICKCLJJHCEELFDEAA.jamesg@filanet.com>
MIME-Version: 1.0
In-Reply-To: <E183ULF-0006Jv-00@usw-sf-list2.sourceforge.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 10:18:03 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>

Hi Ben,

> This patch totally removes some of the mechanism in sbp2 to change
> cmds-per-lun and max-outstanding commands. I'm not sure, but I believe
> the old logic may have been a little incorrect.

Thanks for cleaning up some of this.    =)

Many of these defines and load options were sort of hacked-in because of
sbp2 bridge/drive firmware bugs (and for debugging).

> Of main interest are these defines I have now:
>
> #define SBP2_MAX_CMDS_PER_LUN   8
> #define SBP2_MAX_SCSI_QUEUE    (SBP2_MAX_CMDS_PER_LUN *
> SBP2SCSI_MAX_SCSI_IDS)
> #define SBP2_MAX_COMMAND_ORBS  SBP2_MAX_SCSI_QUEUE
>
> This sets the scsi host cmd_per_lun and can_queue. I think that
> cmds-per-lun multiplied by by number of devices per host we support is a
> fair estimation of the total commands outstanding we can have.
>
> Now, it might be safer to do 1 command per lun. Even still, we should
> have enough command orbs, and scsi queue slots to handle atleast 1
> command per lun that we support (so 16 total). I've never heard of a
> host card not being able to handle that (and with per-node-tlabel's we
> can actually support a shitload with lots of nodes now).
>
> James, do you see anything wrong with the above logic, or with the
> attached patch? Maybe we should still support the cmds-per-lun module
> option (I'd like it much better if it were per-node though), but let me
> know.

Note: The SBP2_MAX_CMDS_PER_LUN define is the closest I came to controlling
max commands per sbp2 node (which is also what I'd desired).    =)

Yes, the above is much cleaner (and are good numbers - note: from what I've
seen, the Linux I/O subsystem does an excellent job of taking advantage of
overlapped commands, e.g. SBP2_MAX_CMDS_PER_LUN).... But...

1) I've seen some sbp2 devices/bridges which have problems with overlapped
commands under heavy stress. Spent a lot of unfruitful time trying to narrow
down whether there was a sbp2 driver or sbp2 firmware issue, and determined
that the sbp2 firmware (on certain devices) somehow missed a doorbell once
in a while when running stress (with overlapped commands). I had verified
that the newer Oxsemi bridges handled many overlapped commands (with heavy
stress), with no problems at all. So, suggestion would be that we leave a
module load option for adjusting SBP2_MAX_CMDS_PER_LUN... or, keep the
serialize_io load option (see 2) below).

2) I've also run into one really badly behaved sbp2 device which would not
operate reliably if there even sbp2 operations on-going to other nodes
(quite bizarre). So, I added the serialize_io load option for this case, and
to aid in any debugging of the sbp2 driver (SMP issues, etc.). We might want
to consider keeping this load option (for debugging purposes).

Note that many of the advanced scsi drivers support driver load options for
some of these queuing parameters, to help deal with buggy devices, tune
command tagged queuing depths, etc.

Anyway, just a couple comments...

Cheers,
--James
p.s. It's also very good that you're ripping some of the 1394 packet code
out of the sbp2 driver. I did some of the packet pool stuff originally
because the driver was created for an embedded system running an older linux
kernel (where kmallocs in the critical I/O path was not such a good thing).








