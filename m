content-class: urn:content-classes:message
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----_=_NextPart_001_01C36B51.C1233675"
Subject: RE: missing cpu_to_le32
Message-ID: <0F88EBFA1ECDAB429C6E2500803A10962BFF70@exchange.ttcdas.com>
From: "Alberto Perez" <APerez@TTCDAS.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 25 14:44:04 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

------_=_NextPart_001_01C36B51.C1233675
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable


Guessed? Writing on a shared data structure across a PCI bus without taking=
 care of the endianess. The instruction trashes the first descriptor on a b=
ig-endian machine. And yes, it was tested on a ppc system.
Attached is the patch. You can add it to the tree if you want.=20
Take it easy,=20
Al

-----Original Message-----
From: Ben Collins [mailto:bcollins@debian.org]
Sent: Friday, August 22, 2003 8:15 PM
To: Alberto Perez
Cc: linux1394-devel@lists.sourceforge.net
Subject: Re: missing cpu_to_le32


On Fri, Aug 22, 2003 at 10:55:46AM -0400, Alberto Perez wrote:
> File ohci1394.c
> Function ohci_iso_recv_start=20
> line "cmd->control |=3D DMA_CTL_WAIT;"=20
> regards,

Are these things you just guessed at or what? A little explanation and a
real patch would go a lot further than a line number and a two word
description.

--=20
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/

------_=_NextPart_001_01C36B51.C1233675
Content-Type: application/octet-stream;
	name="diffs"
Content-Transfer-Encoding: base64
Content-Description: diffs
Content-Disposition: attachment;
	filename="diffs"

LS0tIG9oY2kxMzk0LmMJTW9uIEF1ZyAyNSAwODoxODowMyAyMDAzCisrKyBvaGNpMTM5NC5jCU1v
biBBdWcgMjUgMDk6MTE6MDQgMjAwMwpAQCAtMTQ2NCw3ICsxNDY0LDcgQEAKIAlpZiAoc3luYyAh
PSAtMSkgewogCQkvKiBzZXQgc3luYyBmbGFnIG9uIGZpcnN0IERNQSBkZXNjcmlwdG9yICovCiAJ
CXN0cnVjdCBkbWFfY21kICpjbWQgPSAmcmVjdi0+YmxvY2tbcmVjdi0+YmxvY2tfZG1hXTsKLQkJ
Y21kLT5jb250cm9sIHw9IERNQV9DVExfV0FJVDsKKwkJY21kLT5jb250cm9sIHw9IGNwdV90b19s
ZTMyKERNQV9DVExfV0FJVCk7CiAKIAkJLyogbWF0Y2ggc3luYyBmaWVsZCAqLwogCQljb250ZXh0
TWF0Y2ggfD0gKHN5bmMmMHhmKTw8ODsKQEAgLTE2ODgsMTAgKzE2ODgsMTAgQEAKIAkJc3RydWN0
IGRtYV9jbWQgKmltID0gJnJlY3YtPmJsb2NrW3JlY3YtPmJsb2NrX2RtYV07CiAJCQogCQkvKiBj
aGVjayB0aGUgRE1BIGRlc2NyaXB0b3IgZm9yIG5ldyB3cml0ZXMgdG8geGZlclN0YXR1cyAqLwot
CQl1MTYgeGZlcnN0YXR1cyA9IGltLT5zdGF0dXMgPj4gMTY7CisJCXUxNiB4ZmVyc3RhdHVzID0g
bGUzMl90b19jcHUoaW0tPnN0YXR1cykgPj4gMTY7CiAJCQogCQkvKiByZXNjb3VudCBpcyB0aGUg
bnVtYmVyIG9mIGJ5dGVzICpyZW1haW5pbmcgdG8gYmUgd3JpdHRlbiogaW4gdGhlIGJsb2NrICov
Ci0JCXUxNiByZXNjb3VudCA9IGltLT5zdGF0dXMgJiAweEZGRkY7CisJCXUxNiByZXNjb3VudCA9
IGxlMzJfdG9fY3B1KGltLT5zdGF0dXMpICYgMHhGRkZGOwogCiAJCXVuc2lnbmVkIGNoYXIgZXZl
bnQgPSB4ZmVyc3RhdHVzICYgMHgxRjsKIAo=

------_=_NextPart_001_01C36B51.C1233675--



