Subject: Re: Firewire on ARM
References: <635f261e-3b36-c18f-0cce-f0c58ae4b827@gmail.com>
From: Clemens Ladisch <clemens@ladisch.de>
Message-ID: <0cdfa3d4-8a24-c58e-ecf3-917624d897f4@ladisch.de>
Date: Fri, 3 Mar 2017 16:55:01 +0100
MIME-Version: 1.0
In-Reply-To: <635f261e-3b36-c18f-0cce-f0c58ae4b827@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stephan Gatzka wrote:
> I currently try to get it running on a Texas Instruments Sitara board
> with miniPCIe slots. The firewire cards I'm using are an LSI FW643 and a
> Texas Instruments XIO2213. Both cards run without any problems on x86.
>
> I can see both cards on pcie using lspci.
>
> The OHCI driver loads successfully, but no nodes are discovered. Using a
> FireSpy device for sniffing on the firewire wire shows that the Sitara
> never makes any read requests to read out the ConfigROM of other nodes.

Do any interrupts happen (see /proc/interrupts)?

If yes, this might be a problem with DMA.
Do other PCIe cards work?


Regards,
Clemens



