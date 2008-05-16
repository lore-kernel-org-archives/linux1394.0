Date: Fri, 16 May 2008 08:23:15 +0200
From: Tino Keitel <tino.keitel@gmx.de>
Subject: Re: [PATCH 0/5] SCSI and FireWire: fix/add START STOP UNIT for
	SBP-2 disks
Message-ID: <20080516062315.GA4350@dose.home.local>
References: <20080429232606.GA14261@dose.home.local>
	<481874BD.5010807@s5r6.in-berlin.de>
	<20080507180042.GA32629@dose.home.local>
	<tkrat.327b59f1366f8ea0@s5r6.in-berlin.de>
	<tkrat.635f52f7035be2bc@s5r6.in-berlin.de>
	<tkrat.5cf7605228f0006a@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <tkrat.5cf7605228f0006a@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org

Hi,

I applied all patches, and tried it on my system with a SATA, USB and
Firewire disk. All disks spun down at suspend, and spun up again at
resume.

Regards,
Tino



