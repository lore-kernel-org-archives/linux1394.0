Subject: Re: No dma_sync_* during pci_probe? (Sparc, post 2.6.22 regression)
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
In-Reply-To: <4767A323.7090205@s5r6.in-berlin.de>
References: <bug-9160-4803@http.bugzilla.kernel.org/>
	<47112797.7060003@s5r6.in-berlin.de>	<47670BDF.80409@s5r6.in-berlin.de>
	<20071217.165032.41424988.davem@davemloft.net>
	<4767A323.7090205@s5r6.in-berlin.de>
Date: Thu, 20 Dec 2007 08:08:13 +1100
Message-Id: <1198098493.31714.2.camel@pasglop>
Mime-Version: 1.0
Reply-To: benh@kernel.crashing.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: krh@bitplanet.net, gregkh@suse.de, linux-kernel@vger.kernel.org, sparclinux@vger.kernel.org, linux1394-devel@lists.sourceforge.net, David Miller <davem@davemloft.net>


On Tue, 2007-12-18 at 11:38 +0100, Stefan Richter wrote:
> So, ohci->card.device is in fact &pci_dev->dev.
> 
> Also note:
>   - The very same code did not oops at this point in 2.6.22.  It only
>     started doing so in 2.6.23.
>   - There has been no other report of this kind for any other
>     architecture yet.  I would expect e.g. the PPC64 folks to report
>     bugs in our dma mappings eventually.

Ignore my previous message... if you are indeed passing &pci_dev->dev,
it should work.

Ben.





