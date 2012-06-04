Date: Tue, 5 Jun 2012 01:00:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: sanity-check MMIO resource
Message-ID: <20120605010003.06a9af91@stein>
In-Reply-To: <4FCD0C47.9050006@ladisch.de>
References: <4FCD0C47.9050006@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 04 Clemens Ladisch wrote:
> pci_request_region() does not fail on resources that have not been
> allocated by the BIOS or by the kernel, so to avoid accessing
> registers that are not there, we have to check for this explicitly.

Applied and pushed out.
-- 
Stefan Richter
-=====-===-- -==- --=-=
http://arcgraph.de/sr/



