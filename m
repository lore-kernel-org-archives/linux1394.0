Message-ID: <4BC6CE3C.5070207@ladisch.de>
Date: Thu, 15 Apr 2010 10:28:44 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: ohci: wait for PHY register accesses to complete
References: <tkrat.04471e923fc70368@s5r6.in-berlin.de>
	<4BC57014.10309@ladisch.de> <4BC57646.1070000@ladisch.de>
	<tkrat.c092905826e2cb4c@s5r6.in-berlin.de>
In-Reply-To: <tkrat.c092905826e2cb4c@s5r6.in-berlin.de>
Content-Type: multipart/mixed; boundary="------------040800080506090106040402"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------040800080506090106040402
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

Stefan Richter wrote:
> On 14 Apr, Clemens Ladisch wrote:
>>> (phy read complete interrupts)
>>> I'm not sure if this would be worth the effort.
>> 
>> On further throught, it probably would be, because some client is
>> waiting for the result.
>> 
>> As for the PHY write, it should be possible to post the new value to
>> the PHY fast enough so that it should not be necessary to sleep in most
>> cases.
>> 
>> I'm going to do some measurements ...

Test program attached; IOMEM_ADDR must be set.

It turns out busy-waiting wasn't that bad an idea, at least when the
PHY is idle.

On my controllers:

TI XIO2200A:
write time: 1928.46 ns, 0.00 polls
 read time: 1893.89 ns, 0.00 polls

VIA VT6308:
write time: 3369.80 ns, 0.99 polls
 read time: 3231.07 ns, 1.01 polls

It would be interesting to see if separate PHY chips are slower.
(In theory, a link-PHY interface at 49.152 MHz can execute a complete
register read transaction in less than 500 ns.)

> Most cases are less of my concern; I also want to cover corner cases if
> I can do so with little code overhead.

On the VIA controller, I wouldn't want to begin sleeping just because
the first poll failed, a second one would probably succeed.

Something like this:

	for (i = 0; i < 100; i++) {
		val = reg_read(ohci, OHCI1394_PhyControl);
		if (...)
			return ...;

		/*
		 * Try a few times without waiting.  Sleeping is necessary
		 * only when the link/PHY interface is busy.
		 */
		if (i >= 3)
			msleep(1);
	}

> Alas, the fact that the link finished writing something to the PHY
> doesn't say whether the PHY acted on it yet.

Successive PHY register accesses are synchronous, and we wouldn't want
to wait for bus resets interrupt, so I don't think we need to concern
ourselves about this.


Regards,
Clemens

--------------040800080506090106040402
Content-Type: text/plain;
 name="phy-timing.c"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="phy-timing.c"

LyogbGluayB3aXRoIC1scnQgKi8KCiNpbmNsdWRlIDxzdGRpby5oPgojaW5jbHVkZSA8dGlt
ZS5oPgojaW5jbHVkZSA8dW5pc3RkLmg+CiNpbmNsdWRlIDxmY250bC5oPgojaW5jbHVkZSA8
c3lzL21tYW4uaD4KCiNkZWZpbmUgT0hDSTEzOTRfQnVzSUQgICAgICAgICAgICAgICAgICAg
ICAgICAweDAxQwojZGVmaW5lIE9IQ0kxMzk0X1BoeUNvbnRyb2wgICAgICAgICAgICAgICAg
ICAgMHgwRUMKI2RlZmluZSAgIE9IQ0kxMzk0X1BoeUNvbnRyb2xfUmVhZChhZGRyKQkoKChh
ZGRyKSA8PCA4KSB8IDB4MDAwMDgwMDApCiNkZWZpbmUgICBPSENJMTM5NF9QaHlDb250cm9s
X1JlYWREb25lCQkweDgwMDAwMDAwCiNkZWZpbmUgICBPSENJMTM5NF9QaHlDb250cm9sX1Jl
YWREYXRhKHIpCSgoKHIpICYgMHgwMGZmMDAwMCkgPj4gMTYpCiNkZWZpbmUgICBPSENJMTM5
NF9QaHlDb250cm9sX1dyaXRlKGFkZHIsIGRhdGEpCSgoKGFkZHIpIDw8IDgpIHwgKGRhdGEp
IHwgMHgwMDAwNDAwMCkKI2RlZmluZSAgIE9IQ0kxMzk0X1BoeUNvbnRyb2xfV3JpdGVQZW5k
aW5nCTB4MDAwMDQwMDAKCi8qIHNlZSAvcHJvYy9pb21lbSAqLwojZGVmaW5lIElPTUVNX0FE
RFIgMHhmZTlmZjgwMAoKdHlwZWRlZiB1bnNpZ25lZCBpbnQgdTMyOwoKaW50IG1haW4odm9p
ZCkKewoJdTMyIHZvbGF0aWxlICpvaGNpX3JlZ3MsICpwaHlfcmVnOwoJc3RydWN0IHRpbWVz
cGVjIHQwLCB0MTsKCWxvbmcgbG9uZyB0OwoJaW50IGZkLCBpLCBwb2xsczsKCglmZCA9IG9w
ZW4oIi9kZXYvbWVtIiwgT19SRFdSKTsKCW9oY2lfcmVncyA9IG1tYXAoTlVMTCwgNDA5Niwg
UFJPVF9SRUFEIHwgUFJPVF9XUklURSwgTUFQX1NIQVJFRCwgZmQsIElPTUVNX0FERFIgJiB+
MHhmZmYpOwoJaWYgKG9oY2lfcmVncyA9PSBNQVBfRkFJTEVEKSB7CgkJcGVycm9yKCJtbWFw
Iik7CgkJcmV0dXJuIDE7Cgl9CgoJb2hjaV9yZWdzICs9IChJT01FTV9BRERSICYgMHhmZmYp
IC8gNDsKCWlmIChvaGNpX3JlZ3NbT0hDSTEzOTRfQnVzSUQvNF0gIT0gMHgzMTMzMzkzNCkg
ewoJCWZwcmludGYoc3RkZXJyLCAibm8gT0hDSSBhdCAlI3hcbiIsIElPTUVNX0FERFIpOwoJ
CXJldHVybiAxOwoJfQoKCXBoeV9yZWcgPSAmb2hjaV9yZWdzW09IQ0kxMzk0X1BoeUNvbnRy
b2wvNF07CgoJdCA9IDA7Cglwb2xscyA9IDA7Cglmb3IgKGkgPSAwOyBpIDwgMTAwOyBpKysp
IHsKCQljbG9ja19nZXR0aW1lKENMT0NLX01PTk9UT05JQywgJnQwKTsKCgkJKnBoeV9yZWcg
PSBPSENJMTM5NF9QaHlDb250cm9sX1dyaXRlKDcsIDApOwoJCXdoaWxlICgqcGh5X3JlZyAm
IE9IQ0kxMzk0X1BoeUNvbnRyb2xfV3JpdGVQZW5kaW5nKQoJCQlwb2xscysrOwoKCQljbG9j
a19nZXR0aW1lKENMT0NLX01PTk9UT05JQywgJnQxKTsKCgkJdCArPSAodDEudHZfc2VjIC0g
dDAudHZfc2VjKSAqIDEwMDAwMDAwMDBMTCArICh0MS50dl9uc2VjIC0gdDAudHZfbnNlYyk7
CgoJCXVzbGVlcCgxMDAwKTsKCX0KCglwcmludGYoIndyaXRlIHRpbWU6ICUuMmYgbnMsICUu
MmYgcG9sbHNcbiIsIHQgLyAxMDAuMCwgcG9sbHMgLyAxMDAuMCk7CgoJdCA9IDA7Cglwb2xs
cyA9IDA7Cglmb3IgKGkgPSAwOyBpIDwgMTAwOyBpKyspIHsKCQljbG9ja19nZXR0aW1lKENM
T0NLX01PTk9UT05JQywgJnQwKTsKCgkJKnBoeV9yZWcgPSBPSENJMTM5NF9QaHlDb250cm9s
X1JlYWQoNyk7CgkJd2hpbGUgKCEoKnBoeV9yZWcgJiBPSENJMTM5NF9QaHlDb250cm9sX1Jl
YWREb25lKSkKCQkJcG9sbHMrKzsKCgkJY2xvY2tfZ2V0dGltZShDTE9DS19NT05PVE9OSUMs
ICZ0MSk7CgoJCXQgKz0gKHQxLnR2X3NlYyAtIHQwLnR2X3NlYykgKiAxMDAwMDAwMDAwTEwg
KyAodDEudHZfbnNlYyAtIHQwLnR2X25zZWMpOwoJfQoKCXByaW50ZigiIHJlYWQgdGltZTog
JS4yZiBucywgJS4yZiBwb2xsc1xuIiwgdCAvIDEwMC4wLCBwb2xscyAvIDEwMC4wKTsKCgly
ZXR1cm4gMDsKfQo=
--------------040800080506090106040402--



