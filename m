From: Brad Hards <bhards@bigpond.net.au>
Subject: Re: [bug] ieee1394/sbp2 - sleeping in invalid context
In-reply-to: <20030729122353.GK17019@phunnypharm.org>
Message-id: <200308031206.42977.bhards@bigpond.net.au>
MIME-version: 1.0
References: <200307262224.13705.bhards@bigpond.net.au>
 <200307292228.37368.bhards@bigpond.net.au>
 <20030729122353.GK17019@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  4 02:14:04 2003
Content-type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On Tue, 29 Jul 2003 22:23 pm, Ben Collins wrote:
> > > This is fixed in the SVN repo now. I'll push to Linus soon.
> >
> > For what this is worth, I'm still seeing it in -test2. Maybe I need to
> > switch to subversion :-(
>
> Current SVN repo isn't synced to Linus yet. Give it time.
I downloaded ieee1394_2.5.tar.gz (which unpacked into trunk/, and I
copied over to my 2.6.0-test2 kernel source tree), and it is spamming my sy=
slogd.
That tarball looks to be more current than your last message, so I
thought I might flag it again.
Debug: sleeping function called from invalid context at include/asm/semapho=
re.h:119
Call Trace:
 [<c011c5fe>] __might_sleep+0x5e/0x62
 [<c030ec20>] hpsb_get_tlabel+0x200/0x220
 [<c030c827>] alloc_hpsb_packet+0xa7/0xd0
 [<c030ef66>] hpsb_make_writepacket+0x86/0x120
 [<c031d020>] sbp2util_allocate_write_packet+0x40/0x80
 [<c031f3d6>] sbp2_link_orb_command+0x86/0x190
 [<c031f583>] sbp2_send_command+0xa3/0xf0
 [<c031fb7a>] sbp2scsi_queuecommand+0xaa/0x200
 [<c02faf00>] scsi_done+0x0/0x80
 [<c02fd470>] scsi_times_out+0x0/0x60
 [<c02faceb>] scsi_dispatch_cmd+0x18b/0x250
 [<c02faf00>] scsi_done+0x0/0x80
 [<c02fd470>] scsi_times_out+0x0/0x60
 [<c02ff0ed>] scsi_init_cmd_errh+0x9d/0xd0
 [<c03002d5>] scsi_request_fn+0x1f5/0x420
 [<c02aebd3>] __elv_add_request+0x33/0x50
 [<c02b139f>] blk_insert_request+0x8f/0x110
 [<c02fee89>] scsi_do_req+0x49/0xa0
 [<c02fed8b>] scsi_insert_special_req+0x3b/0x50
 [<c02ff021>] scsi_wait_req+0x71/0xa0
 [<c02feee0>] scsi_wait_done+0x0/0xd0
 [<c02fbc82>] ioctl_internal_command+0x52/0x180
 [<c02fbe16>] scsi_set_medium_removal+0x66/0x90
 [<c0146b11>] invalidate_inode_pages+0x21/0x30
 [<c0320b9b>] cdrom_release+0x6b/0x130
 [<c03055b0>] sr_block_release+0x0/0x20
 [<c0165b38>] blkdev_put+0x1f8/0x240
 [<c0165dca>] close_bdev_excl+0x1a/0x30
 [<c0163f4c>] kill_block_super+0x3c/0x50
 [<c01629cd>] deactivate_super+0x8d/0x140
 [<c017c845>] __mntput+0x25/0x40
 [<c017d22c>] sys_umount+0x3c/0xa0
 [<c017d2a9>] sys_oldumount+0x19/0x20
 [<c01099d3>] syscall_call+0x7/0xb

That said, after updating, I tried a few tests, including burning a CD and =
playing back
AVI video directly from the CD.

The test setup was a Sony PCG-R505TFP laptop:
02:02.0 FireWire (IEEE 1394): Texas Instruments TSB43AB22 1394a-2000 Contro=
ller
mkisofs 1.15a32 (i586-mandrake-linux-gnu)
Cdrecord 1.11a32 (i586-mandrake-linux-gnu) Copyright (C) 1995-2002 J=F6rg S=
chilling
Linux sg driver version: 3.5.29
Using libscg version 'schily-0.6'
scsibus0:
        0,0,0     0) 'MATSHITA' 'UJDA730 DVD/CDRW' '1.00' Removable CD-ROM

I'd consider the results to be very positive - no errors, stable playback, =
and reasonable speed.

Congratulations to the developers - this is an impressive achievement.

Brad
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.0.7 (GNU/Linux)

iD8DBQE/LG4yW6pHgIdAuOMRAtqsAJ9eOHQn6OPXA2frdt1fECC2DsbgZwCfW2/O
O51rzYX4cpKUWsR+xCXxMTA=3D
=3D+JTt
-----END PGP SIGNATURE-----



