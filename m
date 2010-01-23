Date: Sat, 23 Jan 2010 13:12:11 +0100
From: =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
In-Reply-To: <alpine.DEB.1.10.1001221100570.22769@org-pc51.fy.chalmers.se>
Message-ID: <alpine.DEB.1.10.1001231224320.23926@org-pc51.fy.chalmers.se>
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de>
	<4B546B9E.5010509@s5r6.in-berlin.de> <4B56C59A.9090902@ladisch.de>
	<alpine.DEB.1.10.1001212327390.923@org-pc51.fy.chalmers.se>
	<4B595BEB.7000700@s5r6.in-berlin.de> <4B5976DF.4020301@ladisch.de>
	<alpine.DEB.1.10.1001221100570.22769@org-pc51.fy.chalmers.se>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="276953968-1367609180-1264248739=:23926"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Clemens Ladisch <clemens@ladisch.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

--276953968-1367609180-1264248739=:23926
Content-Type: text/plain; charset="iso-8859-1"; format=flowed
Content-Transfer-Encoding: 8bit


The attached patch solves the problem with spurious -128 s bus_time 
readings when cycle_time wraps, by letting the lowest bit of bus_seconds 
overlap with the highest of cycle_time and handling the mismatch after 
wrap.  By doing the read of bus_seconds before the read of cycle_time, the 
possible issue related to another CPU handling the 64s cycle IRQ 
inbetween is also removed.

Some notes (i.e. where I am not so sure):

- it seemed enough to do the bus_seconds alignment inside 
bus_reset_tasklet also for the case with a newly loaded driver, i.e. not 
also in pci_probe.  Without this initial alignment, the -128 s shift 
happens on the first wrap if the driver was loaded in the 64-127 s 
interval.

- the alignment test inside irq_handler, i.e.

                 if ((cycle_time >> 31) != (atomic_read(&ohci->bus_seconds) & 1))
                         atomic_inc(&ohci->bus_seconds);

should in principle not be needed (no 64 s cycle irqs lost)...  I have 
tested also without it.

Cheers,
Håkan


On Fri, 22 Jan 2010, Håkan Johansson wrote:

>
> On Fri, 22 Jan 2010, Clemens Ladisch wrote:
>
>> Stefan Richter wrote:
>>> One other thing:  ohci->bus_seconds is incremented every 64 seconds, but
>>> prepended to cycle_time which contains 7 bits of cycleSeconds.  Don't we
>>> have one bit duplicated here?
>>
>> irq_handler() does:
>> 	if (event & OHCI1394_cycle64Seconds) {
>> 		cycle_time = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
>> 		if ((cycle_time & 0x80000000) == 0)
>> 			atomic_inc(&ohci->bus_seconds);
>> 	}
>>
>> A better name would be bus_128_seconds.
>
> True...  Based on Stefan's suggestion, I'm working on a way to try to
> resolve the issues by incrementing bus_seconds on every 64 seconds and
> aligning the bottom bit with the top cycle counter bit, thereby getting
> the extra variable needed.
>
> I also think that if one changes the order of the cycle counter read and
> the read of bus_seconds inside ohci_get_bus_time, the second (unverified)
> problem becomes the same as the first, as bus_seconds then in both cases
> is 'older' and can be treated with the same medicin.
>
> Cheers,
> Håkan
--276953968-1367609180-1264248739=:23926
Content-Type: text/x-diff; name="ohci_align_bus_seconds.diff"
Content-Transfer-Encoding: BASE64
Content-ID: <alpine.DEB.1.10.1001231312110.23926@org-pc51.fy.chalmers.se>
Content-Description: 
Content-Disposition: attachment; filename="ohci_align_bus_seconds.diff"

LS0tIC4uL29yaWcvbGludXgtc291cmNlLTIuNi4zMi9kcml2ZXJzL2ZpcmV3
aXJlL29oY2kuYwkyMDEwLTAxLTEwIDA2OjE4OjA4LjAwMDAwMDAwMCArMDEw
MA0KKysrIGRyaXZlcnMvZmlyZXdpcmUvb2hjaS5jCTIwMTAtMDEtMjMgMTI6
MDY6MzguMDAwMDAwMDAwICswMTAwDQpAQCAtMTI1Nyw2ICsxMjU3LDcgQEAN
CiAJdW5zaWduZWQgbG9uZyBmbGFnczsNCiAJdm9pZCAqZnJlZV9yb20gPSBO
VUxMOw0KIAlkbWFfYWRkcl90IGZyZWVfcm9tX2J1cyA9IDA7DQorCXUzMiBj
eWNsZV90aW1lOw0KIA0KIAlyZWcgPSByZWdfcmVhZChvaGNpLCBPSENJMTM5
NF9Ob2RlSUQpOw0KIAlpZiAoIShyZWcgJiBPSENJMTM5NF9Ob2RlSURfaWRW
YWxpZCkpIHsNCkBAIC0xMzY2LDYgKzEzNjcsMTQgQEANCiAJcmVnX3dyaXRl
KG9oY2ksIE9IQ0kxMzk0X1BoeVJlcUZpbHRlckxvU2V0LCB+MCk7DQogI2Vu
ZGlmDQogDQorCS8qIA0KKwkgKiBFbnN1cmUgdGhhdCB0aGUgbG93IGJpdCBv
ZiBidXNfc2Vjb25kcyBpcyBhbGlnbmVkIHRvIHRoZSBoaWdoDQorCSAqIGJp
dCBvZiBjeWNsZV90aW1lLg0KKwkgKi8NCisJY3ljbGVfdGltZSA9IHJlZ19y
ZWFkKG9oY2ksIE9IQ0kxMzk0X0lzb2Nocm9ub3VzQ3ljbGVUaW1lcik7DQor
CWlmICgoY3ljbGVfdGltZSA+PiAzMSkgIT0gKGF0b21pY19yZWFkKCZvaGNp
LT5idXNfc2Vjb25kcykgJiAxKSkNCisJCWF0b21pY19pbmMoJm9oY2ktPmJ1
c19zZWNvbmRzKTsNCisNCiAJc3Bpbl91bmxvY2tfaXJxcmVzdG9yZSgmb2hj
aS0+bG9jaywgZmxhZ3MpOw0KIA0KIAlpZiAoZnJlZV9yb20pDQpAQCAtMTQ1
NCw3ICsxNDYzLDggQEANCiANCiAJaWYgKGV2ZW50ICYgT0hDSTEzOTRfY3lj
bGU2NFNlY29uZHMpIHsNCiAJCWN5Y2xlX3RpbWUgPSByZWdfcmVhZChvaGNp
LCBPSENJMTM5NF9Jc29jaHJvbm91c0N5Y2xlVGltZXIpOw0KLQkJaWYgKChj
eWNsZV90aW1lICYgMHg4MDAwMDAwMCkgPT0gMCkNCisJCWF0b21pY19pbmMo
Jm9oY2ktPmJ1c19zZWNvbmRzKTsNCisJCWlmICgoY3ljbGVfdGltZSA+PiAz
MSkgIT0gKGF0b21pY19yZWFkKCZvaGNpLT5idXNfc2Vjb25kcykgJiAxKSkN
CiAJCQlhdG9taWNfaW5jKCZvaGNpLT5idXNfc2Vjb25kcyk7DQogCX0NCiAN
CkBAIC0xNzg4LDExICsxNzk4LDI4IEBADQogc3RhdGljIHU2NCBvaGNpX2dl
dF9idXNfdGltZShzdHJ1Y3QgZndfY2FyZCAqY2FyZCkNCiB7DQogCXN0cnVj
dCBmd19vaGNpICpvaGNpID0gZndfb2hjaShjYXJkKTsNCi0JdTMyIGN5Y2xl
X3RpbWU7DQorCXUzMiBjeWNsZV90aW1lLCBidXNfc2Vjb25kczsNCiAJdTY0
IGJ1c190aW1lOw0KIA0KKwlidXNfc2Vjb25kcyA9IGF0b21pY19yZWFkKCZv
aGNpLT5idXNfc2Vjb25kcyk7DQorCXNtcF9ybWIoKTsNCiAJY3ljbGVfdGlt
ZSA9IHJlZ19yZWFkKG9oY2ksIE9IQ0kxMzk0X0lzb2Nocm9ub3VzQ3ljbGVU
aW1lcik7DQotCWJ1c190aW1lID0gKCh1NjQpYXRvbWljX3JlYWQoJm9oY2kt
PmJ1c19zZWNvbmRzKSA8PCAzMikgfCBjeWNsZV90aW1lOw0KKw0KKwkvKiAN
CisJICogSWYgdGhlIGhpZ2ggYml0IG9mIGN5Y2xlX3RpbWUgYW5kIHRoZSBs
b3cgYml0IG9mDQorCSAqIGJ1c19zZWNvbmRzIGFncmVlLCB3ZSBhcmUgb2sg
LSBjb21tb24gY2FzZS4gIElmIG5vdCwgYW5kDQorCSAqIHRoZSBoaWdoIGJp
dCBvZiBjeWNsZV90aW1lIGlzIDEgKGxvdyBidXNfc2Vjb25kcyBiaXQgaXMg
MCksDQorCSAqIHdlIGFyZSBqdXN0IHBhc3NlZCBpbnRvIHRoZSBpbnRlcnZh
bCA2NC0xMjcgcywgdXNlIHRoZSBoaWdoDQorCSAqIGJpdCBvZiBjeWNsZV90
aW1lLiAgSWYgdGhlIGhpZ2ggYml0IG9mIGN5Y2xlX3RpbWUgaXMgMCAobG93
DQorCSAqIGJ1c19zZWNvbmRzIGJpdCBpcyAxKSwgdGhlbiBjeWNsZV90aW1l
IGhhcyB3cmFwcGVkIC0gYnV0DQorCSAqIGJ1c19zZWNvbmRzIGhhcyBub3Qg
cmVjb3JkZWQgdGhhdCBldmVudCB5ZXQsIGFkZCAxIHRvIHRoZQ0KKwkgKiBs
b2NhbCBidXNfc2Vjb25kcyBiZWZvcmUgdXNpbmcgaXQuDQorCSAqLw0KKw0K
KwlpZiAoKGN5Y2xlX3RpbWUgPj4gMzEpICE9IChidXNfc2Vjb25kcyAmIDEp
ICYmIChidXNfc2Vjb25kcyAmIDEpKQ0KKwkJYnVzX3NlY29uZHMrKzsNCisN
CisJYnVzX3RpbWUgPSAoKHU2NClidXNfc2Vjb25kcyA8PCAzMSkgfCBjeWNs
ZV90aW1lOw0KIA0KIAlyZXR1cm4gYnVzX3RpbWU7DQogfQ0K

--276953968-1367609180-1264248739=:23926--



