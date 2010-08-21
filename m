Message-ID: <4C700285.9070300@s5r6.in-berlin.de>
Date: Sat, 21 Aug 2010 18:44:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 16577] Firewire drive throughput slow, hangs,
	sbp2_scsi_aborts
References: <bug-16577-4803@https.bugzilla.kernel.org/>
	<201008131322.o7DDMh5W024181@demeter.kernel.org>
	<4C6FFC29.5030104@s5r6.in-berlin.de>
In-Reply-To: <4C6FFC29.5030104@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

> # echo 9216 > /sys/module/scsi_mod/parameters/scsi_logging_level

PS:  Alas this is impractical if your system disk is driven by the kernel's
SCSI core too.
-- 
Stefan Richter
-=====-==-=- =--- =-=-=
http://arcgraph.de/sr/



