Message-ID: <479261ED.1010703@s5r6.in-berlin.de>
Date: Sat, 19 Jan 2008 21:47:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 9734] New: I/O error when inserting a second firewire sata
	disk
References: <bug-9734-11613@http.bugzilla.kernel.org/>
	<1200186705.3656.83.camel@localhost.localdomain>
	<tkrat.da7b74482b7735a6@s5r6.in-berlin.de>
In-Reply-To: <tkrat.da7b74482b7735a6@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: James Bottomley <James.Bottomley@HansenPartnership.com>, Kristian Hoegsberg <krh@bitplanet.net>, linux-scsi@vger.kernel.org, bugme-daemon@bugzilla.kernel.org

Stefan Richter wrote:
> However, the first thing I shall try is to insert a "return
> SCSI_MLQUEUE_HOST_BUSY" early in sbp2_scsi_queuecommand, depending on a
> check of the logical unit's generation.

Doesn't help.  Even worse, it's deadlocky.
-- 
Stefan Richter
-=====-==--- ---= =--==
http://arcgraph.de/sr/



