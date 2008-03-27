From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] firewire: fw-ohci: retry setting HCControl registers due
	to slow SClk init
Date: Thu, 27 Mar 2008 18:16:27 -0400
References: <200803271758.54579.jwilson@redhat.com>
In-Reply-To: <200803271758.54579.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200803271816.28032.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Thursday 27 March 2008 05:58:54 pm Jarod Wilson wrote:
> I've now witnessed multiple occasions where one of my controllers (a very
> poorly working JMicron PCIe card) fails to get its registers properly set
> up in ohci_enable(), apparently due to an occasionally very slow to
> initiate SClk. The easy fix for this problem is to add a tiny while loop
> to try again a time or three after initially enabling LPS before we
> move on (or give up).
>
> Of course, the card still isn't fully functional yet, but this gets it at
> least one tiny step closer...
>
> Signed-off-by: Jarod Wilson <jwilson@redhat.com>

Having some second thoughts about how I wrote this up, might redo it a bit, keying off the first 
HCControlSet, but comments welcome and appreciated...

-- 
Jarod Wilson
jwilson@redhat.com



