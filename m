From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="========GMXBoundary248761069747017"
Subject: tiny libraw1394 patch, part I (still iso recv related)
Message-ID: <24876.1069747017@www27.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 24 23:58:02 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a MIME encapsulated multipart message -
please use a MIME-compliant e-mail program to open it.

Dies ist eine mehrteilige Nachricht im MIME-Format -
bitte verwenden Sie zum Lesen ein MIME-konformes Mailprogramm.

--========GMXBoundary248761069747017
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi,  
  
after some emailing with Dan Maas, here comes a small patch which renames  
the new enum values in raw1394.h from RAW1394_DMA_XXX to  
RAW1394_ISO_DMA_XXX.  
  
If you think this is better, please apply it :-)  
  
Bye  
Alex  
  

-- 
GMX Weihnachts-Special: Seychellen-Traumreise zu gewinnen!

Rentier entlaufen. Finden Sie Rudolph! Als Belohnung winken
tolle Preise. http://www.gmx.net/de/cgi/specialmail/

+++ GMX - die erste Adresse für Mail, Message, More! +++
--========GMXBoundary248761069747017
Content-Type: text/x-diff; name="libraw1394-enum.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="libraw1394-enum.patch"

ZGlmZiAtYnVwIHNyYy9pc28uYyBzcmMucGF0Y2hlZC9pc28uYwotLS0gc3JjL2lzby5jCVRodSBO
b3YgMjAgMTY6NDc6MDMgMjAwMworKysgc3JjLnBhdGNoZWQvaXNvLmMJVHVlIE5vdiAyNSAwODo0
MTozOSAyMDAzCkBAIC0xODgsNyArMTg4LDcgQEAgaW50IHJhdzEzOTRfaXNvX3htaXRfaW5pdChy
YXcxMzk0aGFuZGxlXwogCQkJICBlbnVtIHJhdzEzOTRfaXNvX3NwZWVkIHNwZWVkLAogCQkJICBp
bnQgaXJxX2ludGVydmFsKQogewotCWlmIChkb19pc29faW5pdChoYW5kbGUsIGJ1Zl9wYWNrZXRz
LCBtYXhfcGFja2V0X3NpemUsIGNoYW5uZWwsIHNwZWVkLCBSQVcxMzk0X0RNQV9ERUZBVUxULAor
CWlmIChkb19pc29faW5pdChoYW5kbGUsIGJ1Zl9wYWNrZXRzLCBtYXhfcGFja2V0X3NpemUsIGNo
YW5uZWwsIHNwZWVkLCBSQVcxMzk0X0lTT19ETUFfREVGQVVMVCwKIAkJICAgICAgIGlycV9pbnRl
cnZhbCwgUkFXMTM5NF9JT0NfSVNPX1hNSVRfSU5JVCkpCiAJCXJldHVybiAtMTsKIApAQCAtMjQ2
LDcgKzI0Niw3IEBAIGludCByYXcxMzk0X2lzb19tdWx0aWNoYW5uZWxfcmVjdl9pbml0KHIKIHsK
IAkvKiBhbnkgc3BlZWQgd2lsbCB3b3JrICovCiAJaWYgKGRvX2lzb19pbml0KGhhbmRsZSwgYnVm
X3BhY2tldHMsIG1heF9wYWNrZXRfc2l6ZSwgLTEsIFJBVzEzOTRfSVNPX1NQRUVEXzEwMCwKLQkJ
CVJBVzEzOTRfRE1BX0JVRkZFUkZJTEwsCisJCQlSQVcxMzk0X0lTT19ETUFfQlVGRkVSRklMTCwK
IAkJICAgICAgIGlycV9pbnRlcnZhbCwgUkFXMTM5NF9JT0NfSVNPX1JFQ1ZfSU5JVCkpCiAJCXJl
dHVybiAtMTsKIApkaWZmIC1idXAgc3JjL3JhdzEzOTQuaCBzcmMucGF0Y2hlZC9yYXcxMzk0LmgK
LS0tIHNyYy9yYXcxMzk0LmgJVGh1IE5vdiAyMCAxNjo0NzowMyAyMDAzCisrKyBzcmMucGF0Y2hl
ZC9yYXcxMzk0LmgJVHVlIE5vdiAyNSAwODo0MDozNSAyMDAzCkBAIC01Nyw5ICs1Nyw5IEBAIGVu
dW0gcmF3MTM5NF9pc29fc3BlZWQgewogCiAvKiBUaGUgZG1hIG1vZGUgd2hlbiByZWNlaXZpbmcg
aXNvIGRhdGEuIE11c3QgYmUgc3VwcG9ydGVkIGJ5IGNoaXBzZXQgKi8KIGVudW0gcmF3MTM5NF9p
c29fZG1hX3JlY3ZfbW9kZSB7Ci0JUkFXMTM5NF9ETUFfREVGQVVMVCA9IDAsICAgICAgICAgICAv
KiB1c2UgdGhlIGRlZmF1bHQgbW9kZSwgdGhpcyBpcyBCVUZGRVJGSUxMIGZvciBvaGNpICovCi0J
UkFXMTM5NF9ETUFfQlVGRkVSRklMTCA9IDEsICAgICAgICAvKiBCVUZGRVJfRklMTCBtb2RlICov
Ci0JUkFXMTM5NF9ETUFfUEFDS0VUX1BFUl9CVUZGRVIgPSAyICAvKiBQQUNLRVRfUEVSX0JVRkZF
UiBtb2RlICovCisJUkFXMTM5NF9JU09fRE1BX0RFRkFVTFQgPSAwLCAgICAgICAgICAgLyogdXNl
IHRoZSBkZWZhdWx0IG1vZGUsIHRoaXMgaXMgQlVGRkVSRklMTCBmb3Igb2hjaSAqLworCVJBVzEz
OTRfSVNPX0RNQV9CVUZGRVJGSUxMID0gMSwgICAgICAgIC8qIEJVRkZFUl9GSUxMIG1vZGUgKi8K
KwlSQVcxMzk0X0lTT19ETUFfUEFDS0VUX1BFUl9CVUZGRVIgPSAyICAvKiBQQUNLRVRfUEVSX0JV
RkZFUiBtb2RlICovCiB9OwogCiAvKiByZXR1cm4gdmFsdWVzIGZyb20gaXNvY2hyb25vdXMgeG1p
dC9yZWN2IGhhbmRsZXJzICovCg==


--========GMXBoundary248761069747017--




