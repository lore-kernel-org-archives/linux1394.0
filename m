From: Matthew Galgoci <mgalgoci@redhat.com>
Subject: default max outstanding commands
Message-ID: <Pine.LNX.4.44.0302170149380.30641-200000@lacrosse.corp.redhat.com>
MIME-Version: 1.0
Content-Type: MULTIPART/Mixed; BOUNDARY="279747124-1048119000-1045464413=:30641"
Content-ID: <Pine.LNX.4.44.0302170149381.30641@lacrosse.corp.redhat.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 16 22:51:12 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.
  Send mail to mime@docserver.cac.washington.edu for more info.

--279747124-1048119000-1045464413=:30641
Content-Type: TEXT/PLAIN; CHARSET=US-ASCII
Content-ID: <Pine.LNX.4.44.0302170149382.30641@lacrosse.corp.redhat.com>


Hi folks,

I've been lurking on this list for some time as I've got a handful of
sbp2 block devices that I use under linux. I've got a 60GB drive, a 120GB
drive, and a cdrw.

None of these devices are able to be used with the default 
SBP2SCSI_MAX_OUTSTANDING_CMDS set to 8. With the default, I see the pool
of sbp2 requests often exhauseted and as a result, I recieve bus resets,
which are not very pleasant while burining cds or in general.

I propose setting the default SBP2SCSI_MAX_OUTSTANDING_CMDS to something 
like 64, which seems to quell the exhaustion of sbp2 requests nicely, 
enabling me to read and write multiple sbp2 block devices at ones.

I've already sent such a suggestion to jamesg@filanet.com, but I've not
recieved any response.

Attached you will find a suggested patch that modifies 
SBP2SCSI_MAX_OUTSTANDING_CMDS from the default of 8 to a default of
64.

Kind regards,

Matthew Galgoci

-- 

Matthew Galgoci		"Dirty deeds, done dirt cheap"
System Administrator
Red Hat, Inc
919.754.3700 x44155

--279747124-1048119000-1045464413=:30641
Content-Type: TEXT/PLAIN; CHARSET=US-ASCII;
 NAME=linux-2.4.20-2.30-sbp2-maxoutstandingcmds.patch; charset="US-ASCII"
Content-Transfer-Encoding: base64
Content-Disposition: ATTACHMENT; FILENAME="linux-2.4.20-2.30-sbp2-maxoutstandingcmds.patch"
Content-ID: <Pine.LNX.4.44.0302170146530.30641@lacrosse.corp.redhat.com>

LS0tIGxpbnV4LTIuNC4yMC0yLjMwL2RyaXZlcnMvaWVlZTEzOTQvc2JwMi5oLm9yaWcJMjAwMy0w
Mi0wMyAxMzoxNzo0NS4wMDAwMDAwMDAgLTA1MDANCisrKyBsaW51eC0yLjQuMjAtMi4zMC9kcml2
ZXJzL2llZWUxMzk0L3NicDIuaAkyMDAzLTAyLTA3IDIwOjI5OjU2LjAwMDAwMDAwMCAtMDUwMA0K
QEAgLTI2NSw3ICsyNjUsNyBAQA0KICNkZWZpbmUgU0JQMl9DTFVTVEVSSU5HCQkJRU5BQkxFX0NM
VVNURVJJTkcNCiAjZGVmaW5lIFNCUDJfTUFYX1NHX0VMRU1FTlRfTEVOR1RICTB4ZjAwMA0KICNk
ZWZpbmUgU0JQMlNDU0lfTUFYX1NDU0lfSURTCQkxNgkvKiBNYXggc2JwMiBkZXZpY2UgaW5zdGFu
Y2VzIHN1cHBvcnRlZCAqLw0KLSNkZWZpbmUgU0JQMlNDU0lfTUFYX09VVFNUQU5ESU5HX0NNRFMJ
OAkvKiBNYXggdG90YWwgb3V0c3RhbmRpbmcgc2JwMiBjb21tYW5kcyBhbGxvd2VkIGF0IGEgdGlt
ZSEgKi8NCisjZGVmaW5lIFNCUDJTQ1NJX01BWF9PVVRTVEFORElOR19DTURTCTY0CS8qIE1heCB0
b3RhbCBvdXRzdGFuZGluZyBzYnAyIGNvbW1hbmRzIGFsbG93ZWQgYXQgYSB0aW1lISAqLw0KICNk
ZWZpbmUgU0JQMlNDU0lfTUFYX0NNRFNfUEVSX0xVTgkxIAkvKiBNYXggb3V0c3RhbmRpbmcgc2Jw
MiBjb21tYW5kcyBwZXIgZGV2aWNlIC0gdHVuZSBhcyBuZWVkZWQgKi8NCiAjZGVmaW5lIFNCUDJf
TUFYX1NFQ1RPUlMJCTI1NQkvKiBNYXggc2VjdG9ycyBzdXBwb3J0ZWQgKi8NCiANCi0tLSBsaW51
eC0yLjQuMjAtMi4zMC9kcml2ZXJzL2llZWUxMzk0L3NicDIuYy5vcmlnCTIwMDMtMDItMDMgMTM6
MTk6NTYuMDAwMDAwMDAwIC0wNTAwDQorKysgbGludXgtMi40LjIwLTIuMzAvZHJpdmVycy9pZWVl
MTM5NC9zYnAyLmMJMjAwMy0wMi0wNyAyMDoyOTo0MS4wMDAwMDAwMDAgLTA1MDANCkBAIC04NCw3
ICs4NCw3IEBADQogICogc2JwMl9zZXJpYWxpemVfaW8JCS0gU2VyaWFsaXplIGFsbCBJL08gY29t
aW5nIGRvd24gZnJvbSB0aGUgc2NzaSBkcml2ZXJzIA0KICAqCQkJCSAgKDAgPSBkZXNlcmlhbGl6
ZWQsIDEgPSBzZXJpYWxpemVkLCBkZWZhdWx0ID0gMCkNCiAgKiBzYnAyX21heF9zZWN0b3JzLCAJ
CS0gQ2hhbmdlIG1heCBzZWN0b3JzIHBlciBJL08gc3VwcG9ydGVkIChkZWZhdWx0ID0gMjU1KQ0K
LSAqIHNicDJfbWF4X291dHN0YW5kaW5nX2NtZHMJLSBDaGFuZ2UgbWF4IG91dHN0YW5kaW5nIGNv
bmN1cnJlbnQgY29tbWFuZHMgKGRlZmF1bHQgPSA4KQ0KKyAqIHNicDJfbWF4X291dHN0YW5kaW5n
X2NtZHMJLSBDaGFuZ2UgbWF4IG91dHN0YW5kaW5nIGNvbmN1cnJlbnQgY29tbWFuZHMgKGRlZmF1
bHQgPSA2NCkNCiAgKiBzYnAyX21heF9jbWRzX3Blcl9sdW4JLSBDaGFuZ2UgbWF4IGNvbmN1cnJl
bnQgY29tbWFuZHMgcGVyIHNicDIgZGV2aWNlIChkZWZhdWx0ID0gMSkNCiAgKiBzYnAyX2V4Y2x1
c2l2ZV9sb2dpbgkJLSBTZXQgdG8gemVybyBpZiB5b3UnZCBsaWtlIHRvIGFsbG93IG11bHRpcGxl
IGhvc3RzIHRoZSBhYmlsaXR5DQogICoJCQkJICB0byBsb2cgaW4gYXQgdGhlIHNhbWUgdGltZS4g
U2JwMiBkZXZpY2UgbXVzdCBzdXBwb3J0IHRoaXMsDQpAQCAtMzk5LDcgKzM5OSw3IEBADQogICog
c2JwMiBkZXZpY2VzIGF0dGFjaGVkIChvciBpZiB5b3UgbmVlZCB0byBkbyBzb21lIGRlYnVnZ2lu
ZykuDQogICovDQogTU9EVUxFX1BBUk0oc2JwMl9tYXhfb3V0c3RhbmRpbmdfY21kcywiaSIpOw0K
LU1PRFVMRV9QQVJNX0RFU0Moc2JwMl9tYXhfb3V0c3RhbmRpbmdfY21kcywgIkNoYW5nZSBtYXgg
b3V0c3RhbmRpbmcgY29uY3VycmVudCBjb21tYW5kcyAoZGVmYXVsdCA9IDgpIik7DQorTU9EVUxF
X1BBUk1fREVTQyhzYnAyX21heF9vdXRzdGFuZGluZ19jbWRzLCAiQ2hhbmdlIG1heCBvdXRzdGFu
ZGluZyBjb25jdXJyZW50IGNvbW1hbmRzIChkZWZhdWx0ID0gNjQpIik7DQogc3RhdGljIGludCBz
YnAyX21heF9vdXRzdGFuZGluZ19jbWRzID0gU0JQMlNDU0lfTUFYX09VVFNUQU5ESU5HX0NNRFM7
DQogDQogLyoNCg==

--279747124-1048119000-1045464413=:30641--



