Message-ID: <00a401c34312$30df03a0$0100a8c0@CC714782A>
From: "Dima Rasnitsyn" <rasnitsyn@comcast.net>
Subject: Discrepancy between info on the site and TODO/source code in subversion: Is SBP-2 Multi-LUN  supported?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  5 09:27:06 2003
Content-Type: text/plain;
	charset="koi8-r"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dear 1394 developers,

I believe there is discrepancy between information on your stie and source
code / todo list in subversion.

The site claims that multi-lun devices and particular powerfile are
supported:
SBP-2 Multi-LUN adds support for PowerFile jukeboxes
The Subversion branches/linux-2.4 code now contains support for multiple
logical units in SBP-2 devices. Currently, these show up as SCSI
units/targets since we are not bound to strict SCSI addressing rules. This
means PowerFile optical jukeboxes are now supported. These devices can be
controlled with the mtx utility.

---------

But multi-lun is stubbed in sbp2.c and your TODO list still references the
need to add multi-lun support:
sbp2.c line 2603:
        /*
         * Until we handle multiple luns, just return selection time-out
         * to any IO directed at non-zero LUNs
         */
        if (SCpnt->lun) {
                SCpnt->result = DID_NO_CONNECT << 16;
                done (SCpnt);
                return(0);
        }


TODO:
- Multiple LUN support in SBP-2


So is multi-lun (and in particular PowerFile jukebox) currently supported?

Thank you,
Dima Rasnitsyn.





