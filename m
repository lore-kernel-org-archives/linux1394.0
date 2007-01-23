Date: Tue, 23 Jan 2007 21:18:10 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 0/7] firewire: amended patch series
In-Reply-To: <45B5D90A.7040807@s5r6.in-berlin.de>
Message-ID: <tkrat.919724c40e5305ef@s5r6.in-berlin.de>
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de> 
	<59ad55d30701221408v75c5d851xb7ba33f42877ca14@mail.gmail.com> 
	<45B542C3.3030108@s5r6.in-berlin.de>
	<59ad55d30701221601h256ef54cs151517cb871264d5@mail.gmail.com>
	<45B5D90A.7040807@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
>> On 1/22/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>>> then throws a few
>>>   fw_sbp2: agent died, issuing agent reset
>>>   fw_sbp2: agent reset write rcode=0
>>> and can't read the partition table.
...
> The disk, an OXUF922 based MacPower Icecube 800+, worked flawlessly when
> last tested on sbp2. Looks like we just need to sync sbp2 and fw-sbp2:
> 	sdev->use_10_for_rw = 1 for all,
> 	sdev->use_10_for_ms = 1 for MMC.

I tried with these flags added (on top of the firewire drivers as they
were submitted plus last year's small build fixes) and it still fails to
read the partition table, also with an Initio based HDD and with a TI
based HDD. Must be a different problem. The errors vary, e.g.:

  SCSI device sda: write cache: enabled, read cache: enabled, doesn't support DPO or FUA
   sda:<5>fw_sbp2: sbp2_scsi_abort
  fw_sbp2: no command orb status, rcode=17
  fw_sbp2: sbp2_scsi_abort
  fw_sbp2: no command orb status, rcode=17
  sd 5:0:0:0: scsi: Device offlined - not ready after error recovery
  sd 5:0:0:0: SCSI error: return code = 0x00070000
  end_request: I/O error, dev sda, sector 0
  Buffer I/O error on device sda, logical block 0
[repeated]
   unknown partition table
  sd 5:0:0:0: Attached scsi disk sda

(That aside, we need the mentioned SCSI flags. Patch coming in a
minute.)
-- 
Stefan Richter
-=====-=-=== ---= =-===
http://arcgraph.de/sr/




