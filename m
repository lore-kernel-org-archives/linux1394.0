Message-ID: <50CAE139.1090601@ladisch.de>
Date: Fri, 14 Dec 2012 09:20:09 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/2] sbp-target: a couple of overdue patches...
References: <1355263128-117485-1-git-send-email-bootc@bootc.net>
In-Reply-To: <1355263128-117485-1-git-send-email-bootc@bootc.net>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: target-devel <target-devel@vger.kernel.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Chris Boot wrote:
> Recommendations for PCI-e FW800 cards gladly accepted

That depends on what is available where you want to buy it.

The only current PCIe FW800 chip is the LSI FW643e.  The TI XIO2213B is
actually a PCI controller behind a PCIe/PCI bridge.  Older cards with
an actual PCI chip behind a bridge chip are still sold.

> even better if they have working MSI-X so they can be easily passed
> through to a KVM VM.

The hoary OHCI spec defines only one interrupt, so you get only MSI.


Regards,
Clemens



