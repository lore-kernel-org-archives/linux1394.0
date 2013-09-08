Date: Sun, 8 Sep 2013 17:46:40 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: ubuntu 12.04 power management discrepance & crash failure
Message-ID: <20130908174640.3b4edcdc@stein>
In-Reply-To: <mailman.0.1378362846.31643.linux1394-devel@lists.sourceforge.net>
References: <mailman.0.1378362846.31643.linux1394-devel@lists.sourceforge.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Frej Tulin <frej.tulin@gmail.com>
Cc: linux1394-devel@lists.sf.net

On Sep 03 Frej Tulin wrote:
> Hi
> 
> I'm running ubuntu 12.04 on a dell latitude E5420.
> 
> When the computer wakes up from sleep it displays several lines containing
> "power management discrepancy", e.g.
> [ 3944.693579] [drm:gem6_sanitize_pm] *ERROR* Power management discrepancy:
> GEM6_RP_INTERRUPT_LIMITS expected 1a000000, was 12060000"
> it also tells me to notify linux1394-devel@lists.sf.net, which is why i'm
> writing here.
> 
> The computer also crashes regularly and nothing but a hard reboot helps. I
> haven't noticed any pattern as to when it typically crashes. It seems to be
> random.
> 
> I'm guessing the error message and the frequent crashing are connected.
> 
> Please let me know if you have any insight into this.
> 
> I'm attaching a picture I managed to snap of the error message screen. It
> only ever up for about 1 second or less.
> 
> many thanks
> /frej

Thank you for the report.

Due to the size of the message, it was kept in the moderation queue.  I
now uploaded your attachment to
https://bugzilla.kernel.org/attachment.cgi?id=107601 (slightly reduced in
size).

Here is a transcript of the screenshot:
[ 3944.6...] [drm:gen6_sanitize_pm] *ERROR* Power management discrepancy: GEN6_RP_INTERRUPT_LIMITS expected 1a000000, was 12060000
[ 4010.5...] firewire_ohci: Register access failure - please notify linux1394-devel@lists.sf.net
[21435.6...] [drm:gen6_sanitize_pm] *ERROR* Power management discrepancy: GEN6_RP_INTERRUPT_LIMITS expected 1a000000, was 12060000
[21798.1...] [drm:gen6_sanitize_pm] *ERROR* Power management discrepancy: GEN6_RP_INTERRUPT_LIMITS expected 1a000000, was 12060000
(repeated several times with different timestamps)
[157891.1...] [drm:gen6_sanitize_pm] *ERROR* Power management discrepancy: GEN6_RP_INTERRUPT_LIMITS expected 1a000000, was 12060000

The "Register access failure" is a known unsolved problem with O2Micro
PCIe OHCI-1394 controllers, especially the ones found in several Dell
laptop models.  We are tracking it here:
https://bugzilla.kernel.org/show_bug.cgi?id=43247

If you blacklist the firewire-ohci driver module, i.e. ensure that this
module is never loaded, do the power management messages and the crashes
still happen?

Here are brief, generic instructions how to blacklist kernel modules:
https://ieee1394.wiki.kernel.org/index.php/Juju_Migration#How_to_suppress_auto-loading
Remove the "# " in front of "blacklist firewire-ohci" when you use this.
Most Linux distributions keep such blacklist files in /etc/modprobe.d/.
I.e. the older /etc/modprobe.conf file should probably not be used.
Some distributions load firewire-ohci already from the initrd (initial
RAM disk) rather than from the final filesystem.  In that case you also
need to rebuild the initrd without firewire-ohci, as mentioned at the
wiki page.  If unsure, please search for instructions how to do this
specifically on Ubuntu 12.04.
-- 
Stefan Richter
-=====-===-= =--= -=---
http://arcgraph.de/sr/

