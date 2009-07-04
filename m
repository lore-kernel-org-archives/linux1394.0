Date: Sat, 4 Jul 2009 22:38:19 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH update] firewire: sbp2: add support for disks >2 TB (and
	16 bytes long CDBs)
In-Reply-To: <tkrat.90ae964a94712510@s5r6.in-berlin.de>
Message-ID: <tkrat.372ca02891cf7f55@s5r6.in-berlin.de>
References: <85681F9DCBFF144DA59C70D83EBC1DA2E1EDE7@EIOISER.ioi.com.tw> 
	<49FEFF7A.3090603@s5r6.in-berlin.de>
	<1241448686.3315.27.camel@mulgrave.int.hansenpartnership.com>
	<4A4908C4.1070705@s5r6.in-berlin.de>
	<tkrat.a60470e5bddd2db4@s5r6.in-berlin.de>
	<tkrat.518b97167f27772a@s5r6.in-berlin.de>
	<tkrat.90ae964a94712510@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ronald <Ronald@ioi.com.tw>

On 30 Jun, Stefan Richter wrote:
> Increase the command ORB data structure to transport up to 16 bytes long
> CDBs (instead of 12 bytes), and tell the SCSI mid layer about it.  This
> is notably necessary for READ CAPACITY(16) and friends, i.e. support of
> large disks.

This update will be pushed for inclusion into Linux 2.6.31.

Before:

scsi9 : SBP-2 IEEE-1394
firewire_sbp2: fw1.0: logged in to LUN 0000 (0 retries)
scsi 9:0:0:0: Direct-Access     External RAID             0    PQ: 0 ANSI: 5
sd 9:0:0:0: Attached scsi generic sg6 type 0
sd 9:0:0:0: [sdf] READ CAPACITY(16) failed
sd 9:0:0:0: [sdf] Result: hostbyte=DID_ABORT driverbyte=DRIVER_OK
sd 9:0:0:0: [sdf] Sense not available.
sd 9:0:0:0: [sdf] 4294967296 512-byte hardware sectors: (2.19 TB/2.00 TiB)
sd 9:0:0:0: [sdf] Write Protect is off
sd 9:0:0:0: [sdf] Mode Sense: 10 00 00 00
sd 9:0:0:0: [sdf] Cache data unavailable
sd 9:0:0:0: [sdf] Assuming drive cache: write through
sd 9:0:0:0: [sdf] READ CAPACITY(16) failed
sd 9:0:0:0: [sdf] Result: hostbyte=DID_ABORT driverbyte=DRIVER_OK
sd 9:0:0:0: [sdf] Sense not available.
sd 9:0:0:0: [sdf] Cache data unavailable
sd 9:0:0:0: [sdf] Assuming drive cache: write through
 sdf: unknown partition table
sd 9:0:0:0: [sdf] Attached SCSI disk

After:

scsi10 : SBP-2 IEEE-1394
firewire_sbp2: fw1.0: logged in to LUN 0000 (0 retries)
scsi 10:0:0:0: Direct-Access     External RAID             0    PQ: 0 ANSI: 5
sd 10:0:0:0: Attached scsi generic sg6 type 0
sd 10:0:0:0: [sdf] 4395147504 512-byte hardware sectors: (2.25 TB/2.04 TiB)
sd 10:0:0:0: [sdf] Write Protect is off
sd 10:0:0:0: [sdf] Mode Sense: 10 00 00 00
sd 10:0:0:0: [sdf] Cache data unavailable
sd 10:0:0:0: [sdf] Assuming drive cache: write through
sd 10:0:0:0: [sdf] Cache data unavailable
sd 10:0:0:0: [sdf] Assuming drive cache: write through
 sdf: unknown partition table
sd 10:0:0:0: [sdf] Attached SCSI disk

This is an OXUF936QSE based device with four 750 GB disks in RAID 5
mode.  (I put a filesystem but no partition table on it, hence the
"unknown partition table" is OK.)
-- 
Stefan Richter
-=====-==--= -=== --=--
http://arcgraph.de/sr/




