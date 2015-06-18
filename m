Date: Thu, 18 Jun 2015 21:53:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [RFC] ohci: ALi M5271 hotfix
Message-ID: <20150618215331.0d23e67d@kant>
In-Reply-To: <20150618165048.GA10079@rhlx01.hs-esslingen.de>
References: <20150617072535.GA30533@rhlx01.hs-esslingen.de>
	<20150618150936.0f8680b0@kant>
	<20150618165048.GA10079@rhlx01.hs-esslingen.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Mohr <andim2@users.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net, Andreas Mohr <andi@lisas.de>

On Jun 18 Andreas Mohr wrote:
> On Thu, Jun 18, 2015 at 03:09:36PM +0200, Stefan Richter wrote:
> > Does your ALi card advertise itself as OHCI 1.0 or OHCI 1.1 compliant?
> > I need to check my own card.
[...]
> lspci:
> 
> 00:0b.4 FireWire (IEEE 1394): ULi Electronics Inc. M5253 P1394 OHCI 1.1 Controller (prog-if 10 [OHCI

What about firewire-ohci's initialization message in dmesg, i.e. the one
which comes from the OHCI1394_Version register content?

[...]
> since it would quite likely mean that we should change this "quirk"
> into an actual driver "feature"
> for not setting BIBimageValid (or even config ROM handling as a whole?)
> for hardware < 1.1 (or hardware which advertises 1.1 but is broken).

A few known 1.0 controllers simply ignore the bit like they should
(Agere, NEC, VIA).
-- 
Stefan Richter
-=====-===== -==- =--=-
http://arcgraph.de/sr/



