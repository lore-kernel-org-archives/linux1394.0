Date: Sat, 7 Nov 2015 15:32:09 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Sending a doorbell
Message-ID: <20151107153209.2d6eff54@kant>
In-Reply-To: <5AD0CB1CD3D.000007BDmagnusla@inbox.com>
References: <40dc885909c.00000050magnusla@inbox.com>
	<5AD0CB1CD3D.000007BDmagnusla@inbox.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Magnus La <magnusla@inbox.com>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 05 Magnus La wrote:
> Unfortunately, my understanding is that it actually is a SBP2-doorbell that
> is meant. The following paragraph really is all the information I have
> regarding the doorbell and it is also the only thing that really is 1394-
> specific regarding the commands itself:
> 
> "Time Setting Using IEEE 1394b:
> The host device puts a .TIME command with time parameter to be set in its
> SEND buffer and sends it at least 100 ms prior to the correct time to the
> real-time clock device. The delay is necessary to allow the processor device
> to be prepared for the exact time setting and to hold off enough in the host
> to force a doorbell with the next SCSI command. Without enough delay the
> host will not be able to chain the next SCSI command together with the
> previous command. If the operating system demands it a delay greater than
> 100 ms can be used."

This sounds as if the definition of the TIME command is:  Set the target's
RTC to a specified time at the moment when the initiator sends the next
request after the TIME request.  Can you confirm or correct?

If yes, does the RTC logical unit send completion status to the TIME request
as soon as it can, or does it send completion status only after the next
request was sent, or does it even never send any completion status?

Is this a vendor-defined command set, or a standard one?
Is there a public specification of the command set?
Is this command set also supported over other interconnects besides 1394?
Can you tell us the vendor and model name of the hardware?
Is this custom or commercially available?

> (supposedly the "real-time clock device" mentioned seems to have it's own
> LUN (1, but it doesn't show up in lsscsi or /proc/scsi/scsi))

Please send the output of "crpp < /sys/bus/firewire/devices/fw#/config_rom".
crpp is a python2 script and available as part of linux-firewire-utils, or
standalone from http://me.in-berlin.de/~s5r6/linux1394/utils/.

Also send the parts of the system log (usually /var/log/messages on
traditional syslogd setups) which relate to the device, such as IEEE 1394
discovery, SBP-2 login, SCSI inquiry and so on.

Does the output of "grep . /sys/class/scsi_generic/*/device/*" include
anything that belongs to the RTC logical unit?

[...]
> So currently I'd imagine this leaves me with libraw1394 and manually
> logging in and sending the doorbell. Doing the absolute bare minimum
> required to achieve only that shouldn't be too bad should it? (And hoping
> that logging in won't affect my other operations or the firewire-sbp2 login
> (not sure how that would work, but if it really has it's own LUN I guess I
> should be fine)).

Let's first see some answers to my questions above. :-)

However, a note on libraw1394 just in case:  Forget libraw1394.  If you
really needed direct IEEE 1394 access from userspace (which is not yet clear
whether you really do), then firewire-cdev would be more suitable than
libraw1394:
  - firewire-cdev helps you discover IEEE 1394 nodes.
  - firewire-cdev tracks topology changes for you.
  - libraw1394's API has built-in race conditions between IEEE 1394
    transactions and bus resets.
I gave some pointers to firewire-cdev in "Re: Firewire driver for kernel
3.4" on October 31:  http://marc.info/?l=linux1394-devel&m=144630310627725
-- 
Stefan Richter
-=====-===== =-== --===
http://arcgraph.de/sr/



