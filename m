Date: Sat, 9 Jan 2010 15:33:04 +0000
From: Matthew Garrett <mjg59@srcf.ucam.org>
Subject: Re: OHCI PME events from D3?
Message-ID: <20100109153304.GA15411@srcf.ucam.org>
References: <20100108185956.GA3732@srcf.ucam.org>
	<4B488D13.80008@s5r6.in-berlin.de>
	<4B489E14.1090509@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4B489E14.1090509@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Jan 09, 2010 at 04:17:40PM +0100, Stefan Richter wrote:

> PS:  This is what I wanted to say.  Mere plug-in or similar activity on
> the 1394 bus is not an occasion at which a 1394 OHCI in D3_hot generates
> PMEs.  One of the remote nodes would actively have to send a special
> packet, but in practice, 99.99% of all nodes don't do so.

Ah, ok - that clarifies things. I'd naively assumed that link on 
corresponded to a device being attached, but in the absence of that I'm 
clearly not going to be able to use D3 in a user transparent manner. 
I'll look into whether D1 produces measurable power savings and try 
implementing that.

Thanks!
-- 
Matthew Garrett | mjg59@srcf.ucam.org



