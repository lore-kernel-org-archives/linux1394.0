MIME-Version: 1.0
Date: Mon, 23 Feb 2009 23:17:26 +0100
Message-ID: <3e03d4060902231417r146c403dpf14da69dd8b51f20@mail.gmail.com>
Subject: Patch for firedtv: dvb_frontend_info for FireDTV S2, fix "frequency 
	limits undefined" error
From: Beat Michel Liechti <bml303@gmail.com>
Content-Type: multipart/mixed; boundary=0015174c3d101558d404639d5eca
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--0015174c3d101558d404639d5eca
Content-Type: multipart/alternative; boundary=0015174c3d101558cf04639d5ec8

--0015174c3d101558cf04639d5ec8
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello,

I found that the function fdtv_frontend_init in the file firedtv-fe.c was
missing a case for FIREDTV_DVB_S2 which resulted in "frequency limits
undefined" errors in syslog.

Attached is the patch. Please let me know if it is ok in it's current form.
This is my very first patch so maybe it's lacking a little bit in style,
sorry for that.

Cheerio,

Beat

--0015174c3d101558cf04639d5ec8
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

Hello, <br><br>I found that the function fdtv_frontend_init in the file fir=
edtv-fe.c was missing a case for FIREDTV_DVB_S2 which resulted in &quot;fre=
quency limits undefined&quot; errors in syslog. <br><br>Attached is the pat=
ch. Please let me know if it is ok in it&#39;s current form. This is my ver=
y first patch so maybe it&#39;s lacking a little bit in style, sorry for th=
at. <br>
<br>Cheerio, <br><br>Beat<br>

--0015174c3d101558cf04639d5ec8--

--0015174c3d101558d404639d5eca
Content-Type: text/x-diff; charset=US-ASCII; name="feinit.patch"
Content-Disposition: attachment; filename="feinit.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_frjpg3ij0

RGF0ZTogTW9uLCBGZWIgMjMgMjAwOSAyMzowMzo1MyArMDEwMCAoQ0VUKQpGcm9tOiBCZWF0IE1p
Y2hlbCBMaWVjaHRpIDxibWwzMDNAZ21haWwuY29tPgpTdWJqZWN0OiBmaXJlZHR2OiBkdmJfZnJv
bnRlbmRfaW5mbyBmb3IgRmlyZURUViBTMiwgZml4ICJmcmVxdWVuY3kgbGltaXRzIHVuZGVmaW5l
ZCIgZXJyb3IKClNpZ25lZC1vZmYtYnk6IEJlYXQgTWljaGVsIExpZWNodGkgPGJtbDMwM0BnbWFp
bC5jb20+CgoKLS0tIC4vZmlyZWR0di1mZS5jCTIwMDktMDItMjMgMjI6Mjk6MTAuMDAwMDAwMDAw
ICswMTAwCisrKyAvaG9tZS90di9Qcm9qZWN0cy9rZXJuZWwvbGludXgtMi42LjI4LjUtZmlyZXRy
dW5rL2RyaXZlcnMvbWVkaWEvZHZiL2ZpcmV3aXJlL2ZpcmVkdHYtZmUuYwkyMDA5LTAyLTIzIDIy
OjI1OjUzLjAwMDAwMDAwMCArMDEwMApAQCAtMjAzLDI0ICsyMDMsNiBAQCB2b2lkIGZkdHZfZnJv
bnRlbmRfaW5pdChzdHJ1Y3QgZmlyZWR0diAqCiAJCQkJCSAgRkVfQ0FOX1FQU0s7CiAJCWJyZWFr
OwogCi0JY2FzZSBGSVJFRFRWX0RWQl9TMjoKLQkJZmktPnR5cGUJCT0gRkVfUVBTSzsKLQotCQlm
aS0+ZnJlcXVlbmN5X21pbgk9IDk1MDAwMDsKLQkJZmktPmZyZXF1ZW5jeV9tYXgJPSAyMTUwMDAw
OwotCQlmaS0+ZnJlcXVlbmN5X3N0ZXBzaXplCT0gMTI1OwotCQlmaS0+c3ltYm9sX3JhdGVfbWlu
CT0gMTAwMDAwMDsKLQkJZmktPnN5bWJvbF9yYXRlX21heAk9IDQwMDAwMDAwOwotCi0JCWZpLT5j
YXBzIAkJPSBGRV9DQU5fSU5WRVJTSU9OX0FVVE8JfAotCQkJCQkgIEZFX0NBTl9GRUNfMV8yCXwK
LQkJCQkJICBGRV9DQU5fRkVDXzJfMwl8Ci0JCQkJCSAgRkVfQ0FOX0ZFQ18zXzQJfAotCQkJCQkg
IEZFX0NBTl9GRUNfNV82CXwKLQkJCQkJICBGRV9DQU5fRkVDXzdfOAl8CQkJCQkgIAotCQkJCQkg
IEZFX0NBTl9RUFNLOwotCQlicmVhazsKLQogCWNhc2UgRklSRURUVl9EVkJfQzoKIAkJZmktPnR5
cGUJCT0gRkVfUUFNOwogCg==
--0015174c3d101558d404639d5eca--



