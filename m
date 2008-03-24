Message-ID: <47E80C86.80300@s5r6.in-berlin.de>
Date: Mon, 24 Mar 2008 21:18:14 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Fwd: [Bug 10317] firewire: panic in ohci_cancel_packet
References: <20080324190754.60DDC11D107@picon.linux-foundation.org>
In-Reply-To: <20080324190754.60DDC11D107@picon.linux-foundation.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list to know,

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=10317
...
> hard to reproduce panic:
>  - plugged in two bus powered hubs into PC
>  - got panic in ohci_cancel_packet,
>    called by fw_flush_transactions,
>    called by fw_core_handle_bus_reset,
>    while or right after handle_ar_packet

screenshot:
http://bugzilla.kernel.org/attachment.cgi?id=15416

If you want to comment both on the list and in bugzilla, add Cc: 
bugme-daemon@bugzilla.kernel.org and keep the [Bug ...] in the subject.
-- 
Stefan Richter
-=====-==--- --== ==---
http://arcgraph.de/sr/



