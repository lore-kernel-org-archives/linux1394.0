Date: Thu, 21 Jan 2010 23:45:05 +0100
From: =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
In-Reply-To: <4B56C59A.9090902@ladisch.de>
Message-ID: <alpine.DEB.1.10.1001212327390.923@org-pc51.fy.chalmers.se>
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de>
	<4B546B9E.5010509@s5r6.in-berlin.de> <4B56C59A.9090902@ladisch.de>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="276953968-1030594426-1264113910=:923"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

--276953968-1030594426-1264113910=:923
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit


> The execution time is dominated by the PCI reads.  On my machine, the
> three reads take about four microseconds, the do_gettimeofday() call
> and syscall overhead about one fourth microsecond.

If the PCI reads really take about a microsecond each, I have no need for 
better precision timestamps than that.  It sounds a bit long, though?


Anyhow, the main reason for this mail is a suspicion I got when looking at 
the patch.  In the existing as well as the new code, there is a merge of 
the cycle timer with a course counter (bus_seconds, updated periodically 
by OHCI1394_cycle64Seconds interrupts):

> -	cycle_time = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
> -	bus_time = ((u64)atomic_read(&ohci->bus_seconds) << 32) | cycle_time;

> +	bus_time = ((u64)atomic_read(&ohci->bus_seconds) << 32) | c2;

When the cycle timer wraps, there is a chance that bus_seconds was not 
updated yet and the returned bus_time therefore momentarily goes 128 s 
backwards in time.  I've tested this from userspace with a 2.6.32 kernel 
(unpatched), with the attached modifications to 
libraw1394-2.0.4/tools/testlibraw.c:

   - bus timer: 79:127 79:127 > 79:0 ***
   - bus timer: 80:127 80:127 > 80:0 ***
   - bus timer: 81:127 81:127 > 81:0 ***
   - bus timer: 82:127 82:127 > 82:0 ***

(As far as I can imagine, this error is not an artefact of the other VIA 
brokenness in my system.)  I guess the OHCI1394_cycle64Seconds interrupt 
does not come 'early enough' (if that could be guaranteed at all).  Fix 
could perhaps be to keep another variable cycle_time_for_bus_seconds which 
tells for which cycle_time bus_seconds was incremented, and if the new 
cycle_time < cycle_time_for_bus_seconds, then 1 has to be added to 
bus_seconds.

Not tested:  On a SMP(?) system, it is perhaps also possible that the PCI 
read happens just before a wrap, then another CPU does the 
atomic_inc(&ohci->bus_seconds) in response to an interrupt, and finally 
the read PCI value is anded with atomic_read(&ohci->bus_seconds) of the 
new value, resulting in a time 128 s in the future?  Some locking required 
here?

Cheers,
Håkan
--276953968-1030594426-1264113910=:923
Content-Type: text/x-diff; name="bus_timer_backwards.diff"
Content-Transfer-Encoding: BASE64
Content-ID: <alpine.DEB.1.10.1001212345040.923@org-pc51.fy.chalmers.se>
Content-Description: 
Content-Disposition: attachment; filename="bus_timer_backwards.diff"

LS0tIC4uL29yaWcvbGlicmF3MTM5NC0yLjAuNC90b29scy90ZXN0bGlicmF3
LmMJMjAwOS0wNS0yOCAwNjowNzowNS4wMDAwMDAwMDAgKzAyMDANCisrKyB0
b29scy90ZXN0bGlicmF3LmMJMjAxMC0wMS0yMSAyMzoyNDoxNS4wMDAwMDAw
MDAgKzAxMDANCkBAIC0xNTksNiArMTU5LDUwIEBADQogCSAgICAgICAodW5z
aWduZWQgbG9uZyBsb25nKWxvY2FsX3RpbWUsIGN0aW1lKCZzZWNvbmRzKSk7
DQogfQ0KIA0KK3N0YXRpYyB2b2lkDQorcmVhZF9idXNfdGltZV9iYWNrd2Fy
ZHMocmF3MTM5NGhhbmRsZV90IGhhbmRsZSkNCit7DQorCXF1YWRsZXRfdCB0
aW1lclszXTsNCisJbm9kZWlkX3QgbG9jYWxfaWQ7DQorCWludCBub2RlX2Nv
dW50LCBzZWxmX2lkX2NvdW50LCBpLCByZXR2YWw7DQorDQorCWxvY2FsX2lk
ID0gcmF3MTM5NF9nZXRfbG9jYWxfaWQoaGFuZGxlKSB8IDB4ZmZjMDsNCisN
CisJbWVtc2V0KHRpbWVyLDAsc2l6ZW9mKHRpbWVyKSk7DQorDQorCWZvciAo
IDsgOyBpKyspIHsNCisJCQ0KKwkJcmV0dmFsID0gcmF3MTM5NF9yZWFkKGhh
bmRsZSwgbG9jYWxfaWQsDQorCQkJCSAgICAgIENTUl9SRUdJU1RFUl9CQVNF
ICsgQ1NSX0JVU19USU1FLCA0LCANCisJCQkJICAgICAgJnRpbWVyWzBdKTsN
CisNCisJCXRpbWVyWzBdID0gbnRvaGwodGltZXJbMF0pOw0KKw0KKwkJaWYg
KHJldHZhbCA8IDApIHsNCisJCQlwZXJyb3IoIlxuICAtIGJ1c190aW1lciBt
YXA6IHJhdzEzOTRfcmVhZCBmYWlsZWQgd2l0aCBlcnJvciIpOw0KKwkJCXJl
dHVybjsNCisJCX0NCisJCQ0KKwkJaWYoKGkgJiAweGZmZmZmKSA9PSAwKSB7
DQorCQkJcHJpbnRmKCIgIC0gYnVzIHRpbWVyOiAlZDolZCAlZDolZCAgICAg
IFxyIiwNCisJCQkgICAgICAgdGltZXJbMV0gPj4gNyx0aW1lclsxXSAmIDB4
N2YsDQorCQkJICAgICAgIHRpbWVyWzBdID4+IDcsdGltZXJbMF0gJiAweDdm
KTsNCisJCQlmZmx1c2goc3Rkb3V0KTsNCisJCX0NCisJCQ0KKwkJaWYgKHRp
bWVyWzBdIDwgdGltZXJbMV0pIHsNCisJCQlwcmludGYoIiAgLSBidXMgdGlt
ZXI6ICVkOiVkICVkOiVkID4gJWQ6JWQgKioqXG4iLA0KKwkJCSAgICAgICB0
aW1lclsyXSA+PiA3LHRpbWVyWzJdICYgMHg3ZiwNCisJCQkgICAgICAgdGlt
ZXJbMV0gPj4gNyx0aW1lclsxXSAmIDB4N2YsDQorCQkJICAgICAgIHRpbWVy
WzBdID4+IDcsdGltZXJbMF0gJiAweDdmKTsNCisJCQlmZmx1c2goc3Rkb3V0
KTsNCisJCX0NCisJCQ0KKwkJdGltZXJbMl0gPSB0aW1lclsxXTsNCisJCXRp
bWVyWzFdID0gdGltZXJbMF07DQorCX0NCit9DQorDQogaW50IHRlc3RfY2Fy
ZChpbnQgY2FyZCkNCiB7DQogCXJhdzEzOTRoYW5kbGVfdCBoYW5kbGU7DQpA
QCAtMjY2LDYgKzMxMCw5IEBADQogDQogCWlmIChyZXR2YWwgPCAwKQ0KIAkJ
cGVycm9yKCJwb2xsIGZhaWxlZCIpOw0KKw0KKwlyZWFkX2J1c190aW1lX2Jh
Y2t3YXJkcyhoYW5kbGUpOw0KKw0KIG91dDoNCiAJcmF3MTM5NF9kZXN0cm95
X2hhbmRsZShoYW5kbGUpOw0KIAlyZXR1cm4gbnVtY2FyZHM7DQo=

--276953968-1030594426-1264113910=:923--



