Mime-Version: 1.0
Date: Tue, 10 Nov 2015 00:01:23 -0800
Message-ID: <962122C63CC.00000A19magnusla@inbox.com>
From: Magnus La <magnusla@inbox.com>
Subject: Re: Sending a doorbell
In-Reply-To: <20151107153209.2d6eff54@kant>
References: <5ad0cb1cd3d.000007bdmagnusla@inbox.com>
	<40dc885909c.00000050magnusla@inbox.com>
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

>=20
> This sounds as if the definition of the TIME command is:  Set the
> target's
> RTC to a specified time at the moment when the initiator sends the next
> request after the TIME request.  Can you confirm or correct?
>=20
> If yes, does the RTC logical unit send completion status to the TIME
> request
> as soon as it can, or does it send completion status only after the next
> request was sent, or does it even never send any completion status?

Yes, the procedure for setting the time is as follows (all commands and res=
ponses are in ASCII):

Sent: .TIME
Response: TIME 303-05:46:23.253
Comment: Device time before trying to set the time - this is not necessary =
but included just as a reference.

Sent: .TIME 316-18:05:20.000
Response: TIME 316-18:05:20.000
Comment: Prepare new time to be set, the device responds with the same time.

Sent: .TIME
Response: TIME 303-05:46:23.686
Comment: Since I didn't send a doorbell when asking for the time the new ti=
me has been ignored. When it works the time would have been set to the time=
 that was specified above and the response would have been the new time (TI=
ME 316-18:05:20.000).

>=20
> Is this a vendor-defined command set, or a standard one?
> Is there a public specification of the command set?
> Is this command set also supported over other interconnects besides 1394?
> Can you tell us the vendor and model name of the hardware?
> Is this custom or commercially available?

The command set is described here (but nothing 1394-specific, so not sure i=
f there is much of interest here):=20
http://www.irig106.org/docs/106-15/chapter6.pdf

Chapter 10, however, includes some usage information, mainly:
The paragraph quoted earlier is from:
10.9.8.1 Time Setting Using IEEE 1394b (p. 10-143 / 155)
http://www.irig106.org/docs/106-15/chapter10.pdf

10.9.14.2 IEEE 1394b ORB Format (p. 10-153 / 165)
Describes the login ORB for the RTC device, it uses a password of "RTC" if =
that is relevant for detection.
The ORB formats does seem to make use of some reserved fields, also the fie=
ld width seems to be 32 bit on some fields instead of 64 bits that I've see=
n elsewhere (could be that the documentation is incorrect/old on that part)=
.=20

Device in question:
http://www.calculex.com/Pages/Products/Digital%20Recorders/FlashCache/flash=
cache.html


>> (supposedly the "real-time clock device" mentioned seems to have it's
>> own
>> LUN (1, but it doesn't show up in lsscsi or /proc/scsi/scsi))
>=20
> Please send the output of "crpp <
> /sys/bus/firewire/devices/fw#/config_rom".
> crpp is a python2 script and available as part of linux-firewire-utils,
> or
> standalone from http://me.in-berlin.de/~s5r6/linux1394/utils/.
>=20
> Also send the parts of the system log (usually /var/log/messages on
> traditional syslogd setups) which relate to the device, such as IEEE 1394
> discovery, SBP-2 login, SCSI inquiry and so on.
>=20
> Does the output of "grep . /sys/class/scsi_generic/*/device/*" include
> anything that belongs to the RTC logical unit?
>=20

I made a pastebin of the crpp output, as well as /sys/class/generic/*/devic=
e/* output (I didn't see anything related to the RTC device in there) and t=
he syslog contents from attaching a drive.
http://pastebin.com/04gH5kZX
For whatever it is worth, the RTC device doesn't seem to show up in windows=
 (device manager) either.=20

> [...]
>> So currently I'd imagine this leaves me with libraw1394 and manually
>> logging in and sending the doorbell. Doing the absolute bare minimum
>> required to achieve only that shouldn't be too bad should it? (And
>> hoping
>> that logging in won't affect my other operations or the firewire-sbp2
>> login
>> (not sure how that would work, but if it really has it's own LUN I guess
>> I
>> should be fine)).
>=20
> Let's first see some answers to my questions above. :-)
>=20
> However, a note on libraw1394 just in case:  Forget libraw1394.  If you
> really needed direct IEEE 1394 access from userspace (which is not yet
> clear
> whether you really do), then firewire-cdev would be more suitable than
> libraw1394:
>   - firewire-cdev helps you discover IEEE 1394 nodes.
>   - firewire-cdev tracks topology changes for you.
>   - libraw1394's API has built-in race conditions between IEEE 1394
>     transactions and bus resets.
> I gave some pointers to firewire-cdev in "Re: Firewire driver for kernel
> 3.4" on October 31:
> http://marc.info/?l=3Dlinux1394-devel&m=3D144630310627725
> --
> Stefan Richter
> -=3D=3D=3D=3D=3D-=3D=3D=3D=3D=3D =3D-=3D=3D --=3D=3D=3D
> http://arcgraph.de/sr/

Thanks!

Regards,

Magnus

____________________________________________________________
FREE 3D EARTH SCREENSAVER - Watch the Earth right on your desktop!
Check it out at http://www.inbox.com/earth





