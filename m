From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="========GMXBoundary219631069750887"
Subject: [PATCH] second tiny patch, irq_interval in bufferfill mode (iso recv)
Message-ID: <21963.1069750887@www27.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 25 01:02:02 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, dmaas@maasdigital.com

This is a MIME encapsulated multipart message -
please use a MIME-compliant e-mail program to open it.

Dies ist eine mehrteilige Nachricht im MIME-Format -
bitte verwenden Sie zum Lesen ein MIME-konformes Mailprogramm.

--========GMXBoundary219631069750887
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi,  
  
after some emailing with Dan, my first try to change the irq_interval
parameter in  
bufferfill mode from packets to bytes isn't how he would like to have it,  
additionally there is an issue when specifiying -1 as irq_interval in
bufferfill  
mode, it always ends up as irq_interval==1.  
  
So, attached is a small patch which changes the irq_interval back to packets
 
(as it was before my bufferfill/packet_per_buffer patch). This way it works 
 
completely correct (I think ;-), the irq_interval is translated correctly
into blocks,  
-1 gives an irq for every 1/4 of the complete dma buffer, and 1 gives an irq
for  
every block.  
  
Please apply it, then we have a solution until Dan comes with a correct
patch 
for specifying the irq_interval in bytes.  
  
Bye  
Alex  
  

-- 
GMX Weihnachts-Special: Seychellen-Traumreise zu gewinnen!

Rentier entlaufen. Finden Sie Rudolph! Als Belohnung winken
tolle Preise. http://www.gmx.net/de/cgi/specialmail/

+++ GMX - die erste Adresse für Mail, Message, More! +++
--========GMXBoundary219631069750887
Content-Type: text/x-diff; name="ieee1394-bufferfill_packets.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="ieee1394-bufferfill_packets.patch"

ZGlmZiAtYnVwIGllZWUxMzk0L29oY2kxMzk0LmMgaWVlZTEzOTQucGF0Y2hlZC9vaGNpMTM5NC5j
Ci0tLSBpZWVlMTM5NC9vaGNpMTM5NC5jCVRodSBOb3YgMjAgMTY6NDc6MTMgMjAwMworKysgaWVl
ZTEzOTQucGF0Y2hlZC9vaGNpMTM5NC5jCVR1ZSBOb3YgMjUgMDk6NTI6MDIgMjAwMwpAQCAtMTE5
MywxMSArMTE5MywxMSBAQCBzdGF0aWMgaW50IG9oY2lfaXNvX3JlY3ZfaW5pdChzdHJ1Y3QgaHBz
CiAJCQlnb3RvIGVycjsKIAkJfQogCi0JCS8qIGlzby0+aXJxX2ludGVydmFsIGlzIGluIGJ5dGVz
IC0gdHJhbnNsYXRlIHRoYXQgdG8gYmxvY2tzICovCi0JCWlmIChpc28tPmlycV9pbnRlcnZhbCA8
PSBpc28tPmJ1Zl9zaXplKQorCQkvKiBpc28tPmlycV9pbnRlcnZhbCBpcyBpbiBwYWNrZXRzIC0g
dHJhbnNsYXRlIHRoYXQgdG8gYmxvY2tzICovCisJCWlmIChpc28tPmlycV9pbnRlcnZhbCA9PSAx
KQogCQkJcmVjdi0+YmxvY2tfaXJxX2ludGVydmFsID0gMTsJCQkKIAkJZWxzZQotCQkJcmVjdi0+
YmxvY2tfaXJxX2ludGVydmFsID0gKGlzby0+aXJxX2ludGVydmFsL2lzby0+YnVmX3NpemUpICoK
KwkJCXJlY3YtPmJsb2NrX2lycV9pbnRlcnZhbCA9IGlzby0+aXJxX2ludGVydmFsICoKIAkJCQkJ
CQkoKHJlY3YtPm5ibG9ja3MrMSkvaXNvLT5idWZfcGFja2V0cyk7CiAJCWlmIChyZWN2LT5ibG9j
a19pcnFfaW50ZXJ2YWwqNCA+IHJlY3YtPm5ibG9ja3MpCiAJCQlyZWN2LT5ibG9ja19pcnFfaW50
ZXJ2YWwgPSByZWN2LT5uYmxvY2tzLzQ7Cg==

--========GMXBoundary219631069750887--




