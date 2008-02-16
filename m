Message-ID: <47B6FBCD.3070102@s5r6.in-berlin.de>
Date: Sat, 16 Feb 2008 16:05:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 11/9 update] firewire: fw-sbp2: enforce a retry of
	__scsi_add_device if bus generation changed
References: <tkrat.f34e34fd91a0695f@s5r6.in-berlin.de>
	<47ACB449.3060200@s5r6.in-berlin.de>
	<tkrat.e02d667ba3320993@s5r6.in-berlin.de>
	<200802101336.57689.jwilson@redhat.com>
	<47B6FADB.1090203@s5r6.in-berlin.de>
In-Reply-To: <47B6FADB.1090203@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> I now committed this patch to linux1394-2.6.git after folding patch
> "firewire: fw-sbp2: retry login if scsi_device was offlined early" into it.

For those who fetch linux1394-2.6.git:  Its master branch has been
rebased onto 2.6.25-rc1.  I hope to avoid rebasing it again until after
2.6.26-rc1.  The patches in linux1394-2.6.git have been reordered thusly:

<origin> <v2.6.25-rc1>
firewire: fw-sbp2: unsigned int vs. unsigned
firewire: fw-sbp2: fix logout before login retry
firewire: fix "kobject_add failed for fw* with -EEXIST"
firewire: fw-sbp2: don't retry login or reconnect after unplug
firewire: log GUID of new devices
firewire: fw-sbp2: add INQUIRY delay workaround
ieee1394: sbp2: add INQUIRY delay workaround
firewire: fw-sbp2: wait for completion of fetch agent reset
firewire: fw-sbp2: log bus_id at management request failures
firewire: fw-sbp2: don't add scsi_device twice
firewire: fw-sbp2: logout and login after failed reconnect
firewire: fw-sbp2: sort includes
firewire: fw-sbp2: enforce a retry of __scsi_add_device if bus
generation changed
<master>

<origin> <v2.6.25-rc1>
firewire: fw-sbp2: relax SCSI DMA alignment
ieee1394: sbp2: relax SCSI DMA alignment
ieee1394: be*_add_cpu conversion
<post-2.6.25>

<origin> <v2.6.25-rc1>
(master)
(post-2.6.25)
Merge branches 'master' and 'post-2.6.25' into for-mm
<for-mm> <for-next>

-- 
Stefan Richter
-=====-==--- --=- =----
http://arcgraph.de/sr/



