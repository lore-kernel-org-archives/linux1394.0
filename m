Message-ID: <47B15F1F.3060704@s5r6.in-berlin.de>
Date: Tue, 12 Feb 2008 09:55:59 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 6/9] firewire: fw-sbp2: don't add scsi_device twice
References: <tkrat.f34e34fd91a0695f@s5r6.in-berlin.de>
	<tkrat.2ef253adcedcb9ea@s5r6.in-berlin.de>
	<47B083A0.4090900@redhat.com> <47B0A50D.6060807@s5r6.in-berlin.de>
In-Reply-To: <47B0A50D.6060807@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> Jarod Wilson wrote:
>> Was the spurious __scsi_add_device simply failing, or was it causing
>> other problems as well?

> SCSI core looks up whether the scsi_target and the scsi_device already
> exist.  If so, __scsi_add_device succeeds (there should also be a log
> message "scsi scan: device exists on %s\n") and returns the pointer to
> the existing scsi_device.

PS:  This behavior is undocumented and we shouldn't rely on it.
-- 
Stefan Richter
-=====-==--- --=- -==--
http://arcgraph.de/sr/



