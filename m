Message-ID: <4B541DE6.7070004@ladisch.de>
Date: Mon, 18 Jan 2010 09:37:58 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>	<4B3BE2B7.5030301@s5r6.in-berlin.de>	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
In-Reply-To: <alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
Content-Type: multipart/mixed; boundary="------------070501000808030702080709"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?SMOla2FuIEpvaGFuc3Nvbg==?= <f96hajo@chalmers.se>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

This is a multi-part message in MIME format.
--------------070501000808030702080709
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>>H=C3=A5kan Johansson wrote:
>>> 0000:00:01.0 FireWire (IEEE 1394): VIA Technologies, Inc. VT6306 Fire I=
I IEEE 1394 OHCI Link Layer Controller (rev 46)

Mine is a newer revision (rev c0), but has the same problems.

> Stefan Richter wrote on 2009-12-31:
>> This is consistent with what I heard from Pieter (Cc'd) already:  Some
>> controllers do not perform cycle timer register accesses atomically.  In
>> these two examples, the controller missed to show that the cycleTimer
>> part should already be increased.
>>=20
>> There is also a second failure mode encountered with other controllers:
>> Sometimes the register read returns all zeros.
>>
>>>     cycle timer: 119 3418 0255 -  1262209833.721366
>>>   * cycle timer: 119 3418 0226 -  1262209833.721368
>>
>>This one is curious.

I've written my own test program (attached); example output is at
<http://www.alsa-project.org/~clemens/via-firewire-cycle-register-errors.tx=
t>.
(Two normal consecutive reads should differ by about 0x26 ticks.)

It looks as if VIA controllers have a third bug: if the register is read
when the lowest _six_ bits are overflowing from 111111 to 000000, the
low eight bits are garbled.

About 0.1% of all reads can be proven wrong (because they move backwards
in time).

> Since we have two not quite unimportant users of this ioctl --- FFADO
> and libdc1394 --- it may be worth to move this workaround for hardware
> bugs into the kernel.  Opinions?

It looks as if the workaround needs to sample the register multiple
times with interrupts disabled, so we have no choice anyway ...


Best regards,
Clemens

--------------070501000808030702080709
Content-Type: text/plain;
 name="fw-cycle-errors.c"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="fw-cycle-errors.c"

I2luY2x1ZGUgPHN0ZGlvLmg+CiNpbmNsdWRlIDxzdGRsaWIuaD4KI2luY2x1ZGUgPGZjbnRs
Lmg+CiNpbmNsdWRlIDxzeXMvaW9jdGwuaD4KI2luY2x1ZGUgPGxpbnV4L2ZpcmV3aXJlLWNk
ZXYuaD4KCnN0YXRpYyBpbnQgZmQ7CgpzdGF0aWMgaW5saW5lIHZvaWQgZ2V0X2N5Y2xlX3Rp
bWVyKF9fdTMyKiBjeWNsZSwgX191NjQgKmxvY2FsKQp7CglzdHJ1Y3QgZndfY2Rldl9nZXRf
Y3ljbGVfdGltZXIgZ2N0OwoKCWlmIChpb2N0bChmZCwgRldfQ0RFVl9JT0NfR0VUX0NZQ0xF
X1RJTUVSLCAmZ2N0KSA8IDApIHsKCQlwZXJyb3IoImdldCBjeWNsZSB0aW1lciIpOwoJCWV4
aXQoMSk7Cgl9CgkqY3ljbGUgPSBnY3QuY3ljbGVfdGltZXI7CgkqbG9jYWwgPSBnY3QubG9j
YWxfdGltZTsKfQoKaW50IG1haW4odm9pZCkKewoJX191MzIgdDAsIHQxOwoJX191NjQgbG9j
YWwwLCBsb2NhbDE7CglfX3MzMiBkaWZmOwoKCWZkID0gb3BlbigiL2Rldi9mdzAiLCBPX1JE
V1IpOwoJaWYgKGZkID09IC0xKSB7CgkJcGVycm9yKCIvZGV2L2Z3MCIpOwoJCXJldHVybiAx
OwoJfQoJZm9yICg7OykgewoJCWdldF9jeWNsZV90aW1lcigmdDAsICZsb2NhbDApOwoJCWdl
dF9jeWNsZV90aW1lcigmdDEsICZsb2NhbDEpOwoJCS8qIGlnbm9yZSBpZiBpbnRlcnZhbCBp
cyB0b28gbG9uZyAocHJvYmFibHkgaW50ZXJydXB0ZWQpICovCgkJaWYgKGxvY2FsMSAtIGxv
Y2FsMCA+IDEpCgkJCWNvbnRpbnVlOwoJCWRpZmYgPSB0MSAtIHQwOwoJCWlmIChkaWZmIDwg
MCkKI2RlZmluZSBGSUVMRFModCkgKHQpID4+IDI1LCAoKHQpID4+IDEyKSAmIDB4MWZmZiwg
KHQpICYgMHhmZmYKCQkJcHJpbnRmKCIlMDJ4OiUwNHg6JTAzeCAtPiAlMDJ4OiUwNHg6JTAz
eFxuIiwKCQkJICAgICAgIEZJRUxEUyh0MCksIEZJRUxEUyh0MSkpOwoJfQoJcmV0dXJuIDA7
Cn0K
--------------070501000808030702080709--



