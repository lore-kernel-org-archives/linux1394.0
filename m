Subject: Re: [FFADO-devel] edirol fa-101 on debian (own kernel)
From: Nova Viator <nova@viator.si>
In-Reply-To: <4675B46F.5010102@s5r6.in-berlin.de>
References: <20070515001823.0a2ab3e4.nova@viator.si>
	<46496E7E.40901@joow.be>  <46499295.8010009@s5r6.in-berlin.de>
	<1182116889.4624.40.camel@wonko> <4675B46F.5010102@s5r6.in-berlin.de>
Date: Mon, 18 Jun 2007 02:27:51 +0200
Message-Id: <1182126471.4624.71.camel@wonko>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

On Mon, 2007-06-18 at 00:23 +0200, Stefan Richter wrote:

> Hmm, I'm not experienced with FireWire streaming appliations, so this
> doesn't tell me a lot.  What about "dmesg | tail" right after you got
> the invalid argument/ buffer underrun error?

not a thing.


> What card is it?  I.e. "lspci" or shorter "lspci | grep 1394".
$ lspci | grep 1394
05:07.0 FireWire (IEEE 1394): NEC Corporation uPD72874 IEEE1394 OHCI 1.1
3-port PHY-Link Ctrlr (rev 01)

(
the cardbus one on my laptop, which seems to be connected to freezes,
is 
16:00.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host
Controller (rev 80)
)

ll.
-- 
... the HIGHWAY is made out of LIME JELLO and my HONDA is a barbequeued
OYSTER!  Yum!

+ http://viator.si




