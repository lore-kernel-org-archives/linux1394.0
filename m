Date: Wed, 30 Dec 2009 23:02:48 +0100
From: =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Subject: read_cycle_timer backwards for sub-cycle 0000, 0001
Message-ID: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="276953968-168825523-1262210574=:19198"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--276953968-168825523-1262210574=:19198
Content-Type: text/plain; charset="ISO-8859-15"; format=flowed
Content-Transfer-Encoding: 8bit


Hi,

I just found when reading raw1394_read_cycle_timer in a tight loop that 
the values are not monotonically increasing.  For sub-cycles 0000 and 
0001, it seems to consistently return the previous (unchanged) cycle 
value, i.e. time is wrong by .125 ms.  For others, I also seen spurious 
smaller mishaps.  Some examples output with the attached patch (vs 
libraw1394-2.0.4/tools/testlibraw.c):

     cycle timer: 119 3390 3003 -  1262209833.717980
     cycle timer: 119 3390 3037 -  1262209833.717982
   * cycle timer: 119 3390 0000 -  1262209833.717983
     cycle timer: 119 3391 0035 -  1262209833.717985
     cycle timer: 119 3391 0069 -  1262209833.717986

     cycle timer: 119 3411 3004 -  1262209833.720606
     cycle timer: 119 3411 3039 -  1262209833.720607
   * cycle timer: 119 3411 0001 -  1262209833.720608
     cycle timer: 119 3412 0036 -  1262209833.720610
     cycle timer: 119 3412 0071 -  1262209833.720611

     cycle timer: 119 3418 0157 -  1262209833.721365
     cycle timer: 119 3418 0255 -  1262209833.721366
   * cycle timer: 119 3418 0226 -  1262209833.721368
     cycle timer: 119 3418 0261 -  1262209833.721369
     cycle timer: 119 3418 0296 -  1262209833.721371

     cycle timer: 119 3442 3002 -  1262209833.724481
     cycle timer: 119 3442 3037 -  1262209833.724483
   * cycle timer: 119 3442 0000 -  1262209833.724484
     cycle timer: 119 3443 0035 -  1262209833.724485
     cycle timer: 119 3443 0070 -  1262209833.724487

taken with kernel:

Linux version 2.6.32-trunk-686 (Debian 2.6.32-3) (ben@decadent.org.uk) 
(gcc version 4.3.4 (Debian 4.3.4-6) ) #1 SMP Thu Dec 24 05:52:30 UTC 2009

00:0c.0 FireWire (IEEE 1394): VIA Technologies, Inc. VT6306 Fire II IEEE 
1394 OHCI Link Layer Controller (rev 46)
00:0c.0 0c00: 1106:3044 (rev 46)

I've seen similar issues on the same box with a 2.6.26 kernel 
(using libraw1394-1.3.0) and also on a powerpc (again 2.6.26 and 1.3.0)

0000:00:01.0 FireWire (IEEE 1394): VIA Technologies, Inc. VT6306 Fire II 
IEEE 1394 OHCI Link Layer Controller (rev 46)
0000:00:01.0 0c00: 1106:3044 (rev 46)

Well, it seem to be the same kind of controller in the two machines... 
This exhausts my current firewire hardware pool  :-)

Perhaps this is known from before?  I have not been able to find any 
mentioning of it however.

Curious,
Håkan
--276953968-168825523-1262210574=:19198
Content-Type: text/x-diff; name="read_cycle_timer_backwards.diff"
Content-Transfer-Encoding: BASE64
Content-ID: <alpine.DEB.1.10.0912302302480.19198@org-pc51.fy.chalmers.se>
Content-Description: 
Content-Disposition: attachment; filename="read_cycle_timer_backwards.diff"

LS0tIC4uL29yaWcvbGlicmF3MTM5NC0yLjAuNC90b29scy90ZXN0bGlicmF3
LmMJMjAwOS0wNS0yOCAwNjowNzowNS4wMDAwMDAwMDAgKzAyMDANCisrKyB0
b29scy90ZXN0bGlicmF3LmMJMjAwOS0xMi0zMCAyMjo1MDoyNC4wMDAwMDAw
MDAgKzAxMDANCkBAIC0xNTksNiArMTU5LDQ4IEBADQogCSAgICAgICAodW5z
aWduZWQgbG9uZyBsb25nKWxvY2FsX3RpbWUsIGN0aW1lKCZzZWNvbmRzKSk7
DQogfQ0KIA0KKyNkZWZpbmUgTlVNX1NBTVBMRVMgMTAwMDAwDQorDQorc3Rh
dGljIHZvaWQNCityZWFkX2N5Y2xlX3RpbWVyX2JhY2t3YXJkcyhyYXcxMzk0
aGFuZGxlX3QgaGFuZGxlKQ0KK3sNCisJdV9pbnQzMl90ICpjdDsNCisJdV9p
bnQ2NF90ICpsb2NhbF90aW1lOw0KKwl0aW1lX3Qgc2Vjb25kczsNCisJaW50
IHJldHZhbDsNCisJaW50IGk7DQorCWludCBkb3ByaW50ID0gMDsNCisNCisJ
Y3QgPSBtYWxsb2MoTlVNX1NBTVBMRVMgKiBzaXplb2YoY3RbMF0pKTsNCisJ
bG9jYWxfdGltZSA9IG1hbGxvYyhOVU1fU0FNUExFUyAqIHNpemVvZihsb2Nh
bF90aW1lWzBdKSk7DQorDQorCWZvciAoaSA9IDA7IGkgPCBOVU1fU0FNUExF
UzsgaSsrKSB7DQorCQlyZXR2YWwgPSByYXcxMzk0X3JlYWRfY3ljbGVfdGlt
ZXIoaGFuZGxlLCAmY3RbaV0sICZsb2NhbF90aW1lW2ldKTsNCisJCWlmIChy
ZXR2YWwgPCAwKSB7DQorCQkJcGVycm9yKCJcbiAgLSByYXcxMzk0X3JlYWRf
Y3ljbGVfdGltZXIgZmFpbGVkIHdpdGggZXJyb3IiKTsNCisJCQlyZXR1cm47
DQorCQl9DQorCX0NCisNCisJZm9yIChpID0gMDsgaSA8IE5VTV9TQU1QTEVT
LTE7IGkrKykgew0KKwkJaWYgKGN0W2krMV0gPiBjdFtpKzJdKSB7DQorCQkJ
cHJpbnRmICgiXG4iKTsNCisJCQlkb3ByaW50ID0gNTsNCisJCX0NCisJCWlm
ICghZG9wcmludCkNCisJCQljb250aW51ZTsNCisJCWRvcHJpbnQtLTsNCisN
CisJCXByaW50ZigiICAlYyBjeWNsZSB0aW1lcjogJTAzZCAlMDRkICUwNGQg
LSAiLA0KKwkJICAgICAgIChpID4gMCAmJiBjdFtpXSA8IGN0W2ktMV0pID8g
JyonIDogJyAnLA0KKwkJICAgICAgIGN0W2ldID4+IDI1LCAoY3RbaV0gPj4g
MTIpICYgMHgxZmZmLCBjdFtpXSAmIDB4ZmZmKTsNCisJCXNlY29uZHMgPSBs
b2NhbF90aW1lW2ldIC8gMTAwMDAwMDsNCisJCXByaW50ZigiICVsbGQuJTA2
bGxkXG4iLA0KKwkJICAgICAgICh1bnNpZ25lZCBsb25nIGxvbmcpbG9jYWxf
dGltZVtpXSAvIDEwMDAwMDAsDQorCQkgICAgICAgKHVuc2lnbmVkIGxvbmcg
bG9uZylsb2NhbF90aW1lW2ldICUgMTAwMDAwMCk7DQorCX0NCit9DQorDQog
aW50IHRlc3RfY2FyZChpbnQgY2FyZCkNCiB7DQogCXJhdzEzOTRoYW5kbGVf
dCBoYW5kbGU7DQpAQCAtMjQ3LDYgKzI4OSw4IEBADQogCXRlc3RfY29uZmln
X3JvbShoYW5kbGUpOw0KIAlyZWFkX2N5Y2xlX3RpbWVyKGhhbmRsZSk7DQog
DQorCXJlYWRfY3ljbGVfdGltZXJfYmFja3dhcmRzKGhhbmRsZSk7DQorDQog
CXByaW50ZigiXG4gIC0gcG9zdGluZyAweGRlYWRiZWVmIGFzIGFuIGVjaG8g
cmVxdWVzdFxuIik7DQogCXJhdzEzOTRfZWNob19yZXF1ZXN0KGhhbmRsZSwg
MHhkZWFkYmVlZik7DQogDQo=

--276953968-168825523-1262210574=:19198--



