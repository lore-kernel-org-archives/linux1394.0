From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="========GMXBoundary142851065084050"
Subject: [PATCH] last missing part of iso_recv_flush() function
Message-ID: <14285.1065084050@www38.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct  2 01:42:03 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a MIME encapsulated multipart message -
please use a MIME-compliant e-mail program to open it.

Dies ist eine mehrteilige Nachricht im MIME-Format -
bitte verwenden Sie zum Lesen ein MIME-konformes Mailprogramm.

--========GMXBoundary142851065084050
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit

Hi, 
 
my raw1394_iso_recv_flush() patch already made it into svn, both libraw1394
and ieee1394 modules. 
The only thing which is missing is the header entry in raw1394.h 
Patch attached, please apply. 
 
Bye 
Alex 
 
 
 

-- 
NEU FÜR ALLE - GMX MediaCenter - für Fotos, Musik, Dateien...
Fotoalbum, File Sharing, MMS, Multimedia-Gruß, GMX FotoService

Jetzt kostenlos anmelden unter http://www.gmx.net

+++ GMX - die erste Adresse für Mail, Message, More! +++
--========GMXBoundary142851065084050
Content-Type: text/x-diff; name="raw1394.h.iso_recv_flush.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="raw1394.h.iso_recv_flush.patch"

LS0tIHNyYy9yYXcxMzk0LmgJVGh1IFNlcCAxMSAwNDo0NzoyMiAyMDAzCisrKyBmbHVzaF9wYXRj
aC9yYXcxMzk0LmgJVGh1IE9jdCAgMiAxMDo0NDo1NSAyMDAzCkBAIC0xMzUsNiArMTM1LDkgQEAg
aW50IHJhdzEzOTRfaXNvX3htaXRfd3JpdGUocmF3MTM5NGhhbmRsZQogLyogd2FpdCB1bnRpbCBh
bGwgcXVldWVkIHBhY2tldHMgaGF2ZSBiZWVuIHNlbnQgKi8KIGludCByYXcxMzk0X2lzb194bWl0
X3N5bmMocmF3MTM5NGhhbmRsZV90IGhhbmRsZSk7CiAKKy8qIGZsdXNoIGFsbCBhbHJlYWR5IHJl
Y2VpdmVkIGlzbyBwYWNrZXRzIGZyb20ga2VybmVsIGludG8gdXNlciBzcGFjZSovCitpbnQgcmF3
MTM5NF9pc29fcmVjdl9mbHVzaChyYXcxMzk0aGFuZGxlX3QgaGFuZGxlKTsKKwogdm9pZCByYXcx
Mzk0X2lzb19zdG9wKHJhdzEzOTRoYW5kbGVfdCBoYW5kbGUpOwogdm9pZCByYXcxMzk0X2lzb19z
aHV0ZG93bihyYXcxMzk0aGFuZGxlX3QgaGFuZGxlKTsKIAo=

--========GMXBoundary142851065084050--




