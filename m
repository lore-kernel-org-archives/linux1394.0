Date: Fri, 28 Feb 2014 11:50:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci: Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20140228115008.1cf19a26@stein>
In-Reply-To: <CA+7wUszc1EEN0dJYQEh-xGWth1u5BM_zHr=NcxN4hfeCSK21iA@mail.gmail.com>
References: <CA+7wUszc1EEN0dJYQEh-xGWth1u5BM_zHr=NcxN4hfeCSK21iA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Mathieu Malaterre <mathieu.malaterre@gmail.com>
Cc: linux1394-devel@lists.sf.net

On Jan 20 Mathieu Malaterre wrote:
> Dear all,
> 
>   While using a fresh debian wheezy on my DELL Precision M6700, I am
> getting the following:
> 
> Jan 20 10:18:22 larcenet kernel: [    2.004124] firewire_ohci 0000:0c:00.0: setting latency timer to 64
> Jan 20 10:18:22 larcenet kernel: [    2.006588] libata version 3.00 loaded.
> Jan 20 10:18:22 larcenet kernel: [    2.057093] firewire_ohci: Register access failure - please notify linux1394-devel@lists.sf.net
> Jan 20 10:18:22 larcenet kernel: [    2.057102] firewire_ohci: Added fw-ohci device 0000:0c:00.0, OHCI v1.10, 8 IR + 8 IT contexts, quirks 0x10
> Jan 20 10:18:22 larcenet kernel: [    2.152974] thermal LNXTHERM:00: registered as thermal_zone0
> Jan 20 10:18:22 larcenet kernel: [    2.152977] ACPI: Thermal Zone [THM] (55 C)
> 
>   Let me know if this is a know issue or if you need more details.

The issue is known, but the cause is not precisely identified yet.
We track it at https://bugzilla.kernel.org/show_bug.cgi?id=43247.
-- 
Stefan Richter
-=====-====- --=- ===--
http://arcgraph.de/sr/

