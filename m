Message-ID: <47B8A232.9080605@s5r6.in-berlin.de>
Date: Sun, 17 Feb 2008 22:08:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: sbp2: fix rescan-scsi-bus
References: <tkrat.e8f3d31fb5f9fe01@s5r6.in-berlin.de>	
	<tkrat.e66f8acfe9d89925@s5r6.in-berlin.de>
	<1203264186.3082.33.camel@localhost.localdomain>
	<47B875CA.8070900@s5r6.in-berlin.de>
In-Reply-To: <47B875CA.8070900@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org

>> On Sun, 2008-02-17 at 14:57 +0100, Stefan Richter wrote:
>>> rescan-scsi-bus used to add SBP-2 targets which weren't there.

PS:  It probably wasn't clear:  rescan-scsi-bus.sh is *not* necessary
for sbp2 (under Linux 2.6, that is).  The patch merely prevents weird
things from happening if the user runs rescan-scsi-bus.sh on a 2.6 box
with sbp2 driven shosts present.
-- 
Stefan Richter
-=====-==--- --=- =---=
http://arcgraph.de/sr/



