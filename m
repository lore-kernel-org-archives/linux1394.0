Date: Wed, 17 Jan 2024 08:03:52 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: Hard crash when loading firewire-ohci
Message-ID: <20240116230352.GA98566@workstation.local>
References: <20231212001340.t3eo27hjbwj742q3@23.gs>
 <20240116015235.GB89379@workstation.local>
 <kfm24ewu33o2ct4fzfakovv73qaqfwrgrmpsit6z3cvzq3e5u3@r5uvb2pwqurt>
MIME-Version: 1.0
In-Reply-To: <kfm24ewu33o2ct4fzfakovv73qaqfwrgrmpsit6z3cvzq3e5u3@r5uvb2pwqurt>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Tobias Gruetzmacher <tobias-lists@23.gs>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

On Tue, Jan 16, 2024 at 10:38:38PM +0100, Tobias Gruetzmacher wrote:
> The unfortunate truth is that the Asmedia bridge and the 1394 live on
> the same PCIe card (Amazon said it was this one:
> https://www.amazon.de/gp/product/B07S9G4XGB) and I was under the
> impression that is the only way to get Firewire ports on modern hardware
> (which only has PCIe slots) - Or do "native" PCIe Firewire cards exist?

In the market, You can find such cards with:

* Texas Instruments XIO2221 (integrating PCIe-PCI bridge)
* Texas Instruments XIO2213 (integrating PCIe-PCI bridge)
* Texas Instruments XIO2200 (integrating PCIe-PCI bridge)
* LSI FW643
* VIA VT6315


Regards

Takashi Sakamoto



