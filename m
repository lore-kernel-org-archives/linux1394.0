From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="========GMXBoundary46921068638246"
Subject: Re: [PATCH] specifying ohci iso dma receive modes and irq intervals
Message-ID: <4692.1068638246@www8.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 12 04:05:02 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

This is a MIME encapsulated multipart message -
please use a MIME-compliant e-mail program to open it.

Dies ist eine mehrteilige Nachricht im MIME-Format -
bitte verwenden Sie zum Lesen ein MIME-konformes Mailprogramm.

--========GMXBoundary46921068638246
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit

> Hi Alex - The patch looks good. I'd say go ahead and apply it.  
>   
> Regards,  
> Dan  
  
:-)  
  
Well, I have no svn access here, so somebody else has to do it for me.  
  
And I forgot a small change in eth1394.c to make it compile, patch attached.
 
  
Bye  
Alex  
  
  

-- 
NEU FÜR ALLE - GMX MediaCenter - für Fotos, Musik, Dateien...
Fotoalbum, File Sharing, MMS, Multimedia-Gruß, GMX FotoService

Jetzt kostenlos anmelden unter http://www.gmx.net

+++ GMX - die erste Adresse für Mail, Message, More! +++
--========GMXBoundary46921068638246
Content-Type: text/x-diff; name="eth1394.c.diff"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="eth1394.c.diff"

LS0tIGllZWUxMzk0L2V0aDEzOTQuYwlUdWUgT2N0ICA3IDIyOjQzOjA5IDIwMDMKKysrIGllZWUx
Mzk0LnBhdGNoZWQvZXRoMTM5NC5jCVdlZCBOb3YgMTIgMTI6NTU6MTAgMjAwMwpAQCAtMjIwLDcg
KzIyMCw3IEBAIHN0YXRpYyBpbnQgZXRoZXIxMzk0X2luaXRfYmMoc3RydWN0IG5ldF8KIAogCQkJ
cHJpdi0+aXNvID0gaHBzYl9pc29fcmVjdl9pbml0KHByaXYtPmhvc3QsIDE2ICogNDA5NiwKIAkJ
CQkJCSAgICAgICAxNiwgcHJpdi0+YnJvYWRjYXN0X2NoYW5uZWwsCi0JCQkJCQkgICAgICAgMSwg
ZXRoZXIxMzk0X2lzbyk7CisJCQkJCQkgICAgICAgUkFXMTM5NF9ETUFfREVGQVVMVCwgMSwgZXRo
ZXIxMzk0X2lzbyk7CiAJCQlpZiAocHJpdi0+aXNvID09IE5VTEwpIHsKIAkJCQlFVEgxMzk0X1BS
SU5UKEtFUk5fRVJSLCBkZXYtPm5hbWUsCiAJCQkJCSAgICAgICJmYWlsZWQgdG8gY2hhbmdlIGJy
b2FkY2FzdCAiCkBAIC00NzUsNyArNDc1LDcgQEAgc3RhdGljIHZvaWQgZXRoZXIxMzk0X2FkZF9o
b3N0IChzdHJ1Y3QgaAogCXByaXYtPmJyb2FkY2FzdF9jaGFubmVsID0gaG9zdC0+Y3NyLmJyb2Fk
Y2FzdF9jaGFubmVsICYgMHgzZjsKIAogCXByaXYtPmlzbyA9IGhwc2JfaXNvX3JlY3ZfaW5pdCho
b3N0LCAxNiAqIDQwOTYsIDE2LCBwcml2LT5icm9hZGNhc3RfY2hhbm5lbCwKLQkJCQkgICAgICAg
MSwgZXRoZXIxMzk0X2lzbyk7CisJCQkJICAgICAgIFJBVzEzOTRfRE1BX0RFRkFVTFQsIDEsIGV0
aGVyMTM5NF9pc28pOwogCWlmIChwcml2LT5pc28gPT0gTlVMTCkgewogCQlwcml2LT5iY19zdGF0
ZSA9IEVUSEVSMTM5NF9CQ19DTE9TRUQ7CiAJfQo=

--========GMXBoundary46921068638246--




