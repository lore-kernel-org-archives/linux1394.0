Message-ID: <43C2D899.2080302@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 address space
References: <43BFAEE9.7090707@s5r6.in-berlin.de>
In-Reply-To: <43BFAEE9.7090707@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan  9 13:43:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

I wrote:
> Does PCIe provide a bigger host bus address space than PCI?

PCIe obviously supports 64bit addressing. Do newer revisions of 
conventional PCI support more than 32bit addressing? What about PCI-X? TIA.

[sbp2 depends on a <= 32bit address space of the host bus. Single-chip 
FireWire PCIe adapters are available now but I believe they are merely 
based on a PCI FireWire link layer controller plus PCI-PCIe bridge.]
-- 
Stefan Richter
-=====-=-==- ---= -=--=
http://arcgraph.de/sr/



