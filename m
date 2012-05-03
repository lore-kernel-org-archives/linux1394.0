Date: Thu, 3 May 2012 19:58:12 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [FFADO-user] new laptop,bad FW chip (O2Micro)
Message-ID: <20120503195812.7832b726@stein>
In-Reply-To: <4FA28287.3000907@ladisch.de>
References: <alpine.DEB.2.00.1205022329070.3194@macduff.aapsc.com>
	<4FA28287.3000907@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Rick Green <rtg@aapsc.com>
Cc: ffado-user <ffado-user@lists.sourceforge.net>, linux1394-devel@lists.sf.net

On May 03 Clemens Ladisch wrote:
> Rick Green wrote:
> > I've been having trouble with my old eMachines, that I seem to have
> > concluded is a worn 4-pin ieee1394 connector, and not the software bugs as
> > I have long suspected.
> 
> Please not that FireWire connectors are designed so that the cables
> wear out first.  Did you try another cable?

I am not so sure if this is true with the 4-pin port in practice.

Besides, sometimes solder points of connectors to the board get loose.

[...]
> A user on linux1394-devel reports that his O2 Micro controller doesn't
> detect his HD unless it is already plugged in when the driver is loaded
> (i.e., when the computer is booted).

Yep, check out the threads "firewire_ohci : Register access failure -
please notify linux1394-devel@lists.sf.net" at
http://news.gmane.org/gmane.linux.kernel.firewire.devel .

We actually have multiple reports of misbehavior of this controller (under
Linux) in various ways:
  - Some folks who never used any FireWire device with their laptop could
    not suspend or resume the laptop unless firewire-ohci was unloaded
    before suspend.
  - With FireWire devices, I/O only works partially (at least if the
    device was plugged in after boot & controller initialization).

Rick, you should definitely try if you have more luck if you first plug in
and switch on the audio device (or your DVD burner, or both), and /then/
boot the laptop.

If that works, you could also try the following steps which may let you
connect a device after the laptop was already booted:
  # modprobe -r firewire-ohci
  -> plug in and switch on one of the devices or both
  # modprobe firewire-ohci

As you might gather from the linux1394-devel list archive, we are not yet
sure what in particular goes wrong with this chip, let alone how to deal
with it in the drivers.

Also, the "cycle timer register" plays a role in in these recent
discussions.  The cycle timer is (in theory) of no consequence if all you
wanted to was to use a storage device like the DVD burner.  Alas this
register is of great importance to audio device access with FFADO.  So
even if you get to a point to have the audio device detected reliably,
whether FFADO will then be able to maintain the inbound and outbound audio
streams is another question.

Device IDs from some of the previous reports were:

0b:00.0 FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. Device [1217:11f7] (rev 05) (prog-if 10 [OHCI])
	Subsystem: Dell Device [1028:04a4]

09:00.0 FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. Device [1217:13f7] (rev 05) (prog-if 10 [OHCI])
	Subsystem: Dell Device [1028:04b4]

0b:00.0 FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. Device [1217:13f7] (rev 05)

0b:00.0 FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. OZ600 1394a-2000 Controller [1217:11f7] (rev 05)

This is different from what you posted:

08:05.0 FireWire (IEEE 1394) [0c00]: O2 Micro, Inc. Firewire (IEEE 1394) [1217:00f7] (rev 02) (prog-if 10 [OHCI])
 	Subsystem: Dell Device [1028:0275]

Furthermore, you apparently did not get the "Register access failure"
message which the reporters got.  Maybe you are lucky and
  1. your controller is not affected by that issue,
  2. not the port but the cable is defective.

On the other hand, a defective port or cable would result in many more
bus resets that what could be seen in your log indirectly (as three
messages correlated with self-ID complete events --- a proper bus reset
event is followed by a self ID complete event).

To see all interrupt events, including bus reset events which the
driver is normally not even listening for, you can do this:
  # modprobe -r firewire-ohci
  # modprobe firewire-ohci debug=-1

Then plug in a device and see what shows up in /var/log/messages.  This
may result in a storm of log messages, hence be prepared to plug out the
cable before the log fills up your harddisk. :-)

[PS,
in case you want to post a debug log:  The linux1394-devel mailinglist
is configured to allow posts without prior subscription and of up to
100 kB size.]
-- 
Stefan Richter
-=====-===-- -=-= ---==
http://arcgraph.de/sr/

