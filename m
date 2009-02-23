MIME-Version: 1.0
Date: Mon, 23 Feb 2009 23:47:35 +0100
Message-ID: <3e03d4060902231447r1df9f8d0pe65a50773af7fa67@mail.gmail.com>
Subject: Updated patch for firedtv: dvb_frontend_info for FireDTV S2, fix 
	"frequency limits undefined" error
From: Beat Michel Liechti <bml303@gmail.com>
Content-Type: multipart/mixed; boundary=0015174c1418f46a4104639dc979
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--0015174c1418f46a4104639dc979
Content-Type: multipart/alternative; boundary=0015174c1418f46a3b04639dc977

--0015174c1418f46a3b04639dc977
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello,

Here is the same patch again but hopefully a bit better done (references to
files).

Cheerio,

Beat

--0015174c1418f46a3b04639dc977
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

Hello, <br><br>Here is the same patch again but hopefully a bit better done (references to files). <br><br>Cheerio, <br><br>Beat<br>

--0015174c1418f46a3b04639dc977--

--0015174c1418f46a4104639dc979
Content-Type: text/x-diff; charset=US-ASCII; name="bml_feinit.patch"
Content-Disposition: attachment; filename="bml_feinit.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_frjqo1hr0

RGF0ZTogTW9uLCBGZWIgMjMgMjAwOSAyMzowMzo1MyArMDEwMCAoQ0VUKQpGcm9tOiBCZWF0IE1p
Y2hlbCBMaWVjaHRpIDxibWwzMDNAZ21haWwuY29tPgpTdWJqZWN0OiBmaXJlZHR2OiBkdmJfZnJv
bnRlbmRfaW5mbyBmb3IgRmlyZURUViBTMiwgZml4ICJmcmVxdWVuY3kgbGltaXRzIHVuZGVmaW5l
ZCIgZXJyb3IKClNpZ25lZC1vZmYtYnk6IEJlYXQgTWljaGVsIExpZWNodGkgPGJtbDMwM0BnbWFp
bC5jb20+CgotLS0KPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PQotLS0gbGludXgtMi42LjI4LjUtZmlyZWJyYW5jaC9kcml2
ZXJzL21lZGlhL2R2Yi9maXJld2lyZS9maXJlZHR2LWZlLmMub3JpZwkyMDA5LTAyLTIzIDIyOjI1
OjUzLjAwMDAwMDAwMCArMDEwMAorKysgbGludXgtMi42LjI4LjUtZmlyZWJyYW5jaC9kcml2ZXJz
L21lZGlhL2R2Yi9maXJld2lyZS9maXJlZHR2LWZlLmMJMjAwOS0wMi0yMyAyMjoyOToxMC4wMDAw
MDAwMDAgKzAxMDAKQEAgLTIwMyw2ICsyMDMsMjQgQEAgdm9pZCBmZHR2X2Zyb250ZW5kX2luaXQo
c3RydWN0IGZpcmVkdHYgKgogCQkJCQkgIEZFX0NBTl9RUFNLOwogCQlicmVhazsKIAorCWNhc2Ug
RklSRURUVl9EVkJfUzI6CisJCWZpLT50eXBlCQk9IEZFX1FQU0s7CisKKwkJZmktPmZyZXF1ZW5j
eV9taW4JPSA5NTAwMDA7CisJCWZpLT5mcmVxdWVuY3lfbWF4CT0gMjE1MDAwMDsKKwkJZmktPmZy
ZXF1ZW5jeV9zdGVwc2l6ZQk9IDEyNTsKKwkJZmktPnN5bWJvbF9yYXRlX21pbgk9IDEwMDAwMDA7
CisJCWZpLT5zeW1ib2xfcmF0ZV9tYXgJPSA0MDAwMDAwMDsKKworCQlmaS0+Y2FwcyAJCT0gRkVf
Q0FOX0lOVkVSU0lPTl9BVVRPCXwKKwkJCQkJICBGRV9DQU5fRkVDXzFfMgl8CisJCQkJCSAgRkVf
Q0FOX0ZFQ18yXzMJfAorCQkJCQkgIEZFX0NBTl9GRUNfM180CXwKKwkJCQkJICBGRV9DQU5fRkVD
XzVfNgl8CisJCQkJCSAgRkVfQ0FOX0ZFQ183XzgJfAkJCQkJICAKKwkJCQkJICBGRV9DQU5fUVBT
SzsKKwkJYnJlYWs7CisKIAljYXNlIEZJUkVEVFZfRFZCX0M6CiAJCWZpLT50eXBlCQk9IEZFX1FB
TTsKIAo=
--0015174c1418f46a4104639dc979--



