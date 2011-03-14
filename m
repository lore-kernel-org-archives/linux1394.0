Message-ID: <4D7DCD4A.1030203@ladisch.de>
Date: Mon, 14 Mar 2011 09:09:46 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: core: increase default SPLIT_TIMEOUT value
References: <4D74B19B.4030707@ladisch.de> <20110312195656.5609c16d@stein>
In-Reply-To: <20110312195656.5609c16d@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> On Mar 07 Clemens Ladisch wrote:
> > there are chips whose firmwares ignore the configured split timeout and
> > send late split response; known examples are the DM1x00 (BeBoB), TCD22x0
> > (DICE),
> 
> Oh, DICE too?

<https://dev.tctechnologies.tc/tcat/tags/release/public/latest/docs/firmware/tcat_dice_firmware_release_notes.html>:
| Improvement: The DICE system is not capable of handling async requests
| right after a bus reset due to internal housekeeping. In the previous
| firmware an async. request would be acknowledged with ack_pending but
| never responded to. This would result in the Host (Win) timing out and
| retrying after 2 sec. With this fix an ack_busy will be returned and
| the host will retry immediately reducing the 2 sec. to 200ms.
| Applies to: DICE II, DICE Mini/JR

This description isn't quite correct for current firmwares; with the
default timeout, I've seen unsolicited responses after more than 500 ms.

> > This patch changes the default timeout to two seconds, which happens to
> > be the default on other OSes, too.
> 
> Hmm, Windows XP SP3 and Mac OS X 10.4.11 both do not allow to read
> Split_Timeout_Hi or _Lo.
> 
> Clemens, do you have more details on which OSs do use 2 seconds timeout?

Definitely Windows.  The explicit mentioning of this in the description
above might indicate that OS X uses a different value.

> Still, there are alternatives.
>   - firewire-sbp2 ignores 1394 transaction timeouts and relies on SCSI
>     transaction timeout instead.

This is not possible if there isn't another protocol framework on top.

>   - FFADO sets the local node's Split_Timeout (if it was granted
>     permission to access the local node).
> An in-kernel BeBoB or DICE driver could do something along those lines too.

The Split_Timeout register is global, so this patch _does_ something
along these lines.  :-)  The only difference is that with my patch, the
behaviour for _other_ devices does not change just because some audio
driver has been loaded.

Furthermore, these response delay bugs seem to be quite common, so this
patch is likely to reduce problems with other, unknown devices.


Regards,
Clemens



