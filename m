Date: Mon, 30 Sep 2013 08:56:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: ubuntu 12.04 power management discrepance & crash failure
Message-ID: <20130930085659.0c9dab8f@stein>
In-Reply-To: <20130908174640.3b4edcdc@stein>
References: <mailman.0.1378362846.31643.linux1394-devel@lists.sourceforge.net>
	<20130908174640.3b4edcdc@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Frej Tulin <frej.tulin@gmail.com>
Cc: linux1394-devel@lists.sf.net

On Sep 08 Stefan Richter wrote:
> On Sep 03 Frej Tulin wrote:
> > I'm running ubuntu 12.04 on a dell latitude E5420.
> > 
> > When the computer wakes up from sleep it displays several lines containing
> > "power management discrepancy", e.g.
> > [ 3944.693579] [drm:gem6_sanitize_pm] *ERROR* Power management discrepancy:
> > GEM6_RP_INTERRUPT_LIMITS expected 1a000000, was 12060000"
> > it also tells me to notify linux1394-devel@lists.sf.net, which is why i'm
> > writing here.
> > 
> > The computer also crashes regularly and nothing but a hard reboot helps. I
> > haven't noticed any pattern as to when it typically crashes. It seems to be
> > random.
[...]
> I now uploaded your attachment to
> https://bugzilla.kernel.org/attachment.cgi?id=107601 (slightly reduced in
> size).
> 
> Here is a transcript of the screenshot:
> [ 3944.6...] [drm:gen6_sanitize_pm] *ERROR* Power management discrepancy: GEN6_RP_INTERRUPT_LIMITS expected 1a000000, was 12060000
> [ 4010.5...] firewire_ohci: Register access failure - please notify linux1394-devel@lists.sf.net
> [21435.6...] [drm:gen6_sanitize_pm] *ERROR* Power management discrepancy: GEN6_RP_INTERRUPT_LIMITS expected 1a000000, was 12060000
> [21798.1...] [drm:gen6_sanitize_pm] *ERROR* Power management discrepancy: GEN6_RP_INTERRUPT_LIMITS expected 1a000000, was 12060000
> (repeated several times with different timestamps)
> [157891.1...] [drm:gen6_sanitize_pm] *ERROR* Power management discrepancy: GEN6_RP_INTERRUPT_LIMITS expected 1a000000, was 12060000
[...]
> If you blacklist the firewire-ohci driver module, i.e. ensure that this
> module is never loaded, do the power management messages and the crashes
> still happen?
[...]

Hi,
have you had a chance to try blacklisting firewire-ohci, and if so, was it
sufficient to eliminate the random crashes?
-- 
Stefan Richter
-=====-===-= =--= ====-
http://arcgraph.de/sr/

