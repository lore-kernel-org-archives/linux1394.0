Message-Id: <5.0.2.1.2.20030204185713.030f0140@pop.puretec.de>
From: Sancho Dauskardt <sda@bdit.de>
Subject: [patch] sbp2 fixes (SMP deadlock, save flags)
Mime-Version: 1.0
Content-Type: multipart/mixed;
	boundary="=====================_20544687==_"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  4 10:23:07 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: jamesg@filanet.com

--=====================_20544687==_
Content-Type: text/plain; charset="us-ascii"; format=flowed

Hi all,

  after we've spent many sleepless nights with a SMP deadlock in sbp2, 
finally here's a patch.

Issues:
a) the io_request_lock (2.4.x) deadlocks with sbp2_command_lock.
    Codepath 1:
	scsi stack, io_request held
	-> sbp2scsi_queuecommand()
	-> lock sbp2_command_lock.
   Codepath 2:
	ieee1394 core interrupt
	-> sbp2_handle_status_write(), lock sbp2_command_lock
	-> sbp2scsi_complete_command
	-> attempt lock io_request_lock.
   Fixed by releasing sbp2_command_lock befor calling 
sbp2scsi_complete_command .

b) as sbp2scsi_complete_command is called from interrupt context, must it 
not save flags when accessing the spinlock ?
  i.e. when doing spin_lock_irq()/spin_lock_restore(), won't this reenable 
all interrupts ?

Without a) our test box (see archive 8/2002) will deadlock within seconds.
With a) it's moved many gigs from CDRs.

Incase my assumptions about b) are correct, this could be a reason why some 
problems go away with sbp2_serialize_io=1.

The patch should apply to all versions.
Please apply.

- sda
--=====================_20544687==_
Content-Type: application/octet-stream; name="sbp2-smpfixes.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="sbp2-smpfixes.patch"

LS0tIHY3Njcvc2JwMi5jCVR1ZSBGZWIgIDQgMTU6NDM6MzIgMjAwMworKysgc2JwMi5jCVR1ZSBG
ZWIgIDQgMTg6NDc6MTIgMjAwMwpAQCAtMjk2LDYgKzI5Niw5IEBACiAgKgkJICAgcmV0dXJucyB0
aGUgZGVhZCBiaXQgaW4gc3RhdHVzLiBUaGFua3MgdG8gQ2hhbmRhbiAoY2hhbmRhbkB0b2FkLm5l
dCkgZm9yIHRoaXMgb25lLgogICoJMDQvMjcvMDIgLSBGaXggc2JwMiBsb2dpbiBwcm9ibGVtIG9u
IFNNUCBzeXN0ZW1zLCBlbmFibGUgcmVhbCBzcGlubG9ja3MgYnkgZGVmYXVsdC4gKEpTRykKICAq
CTA2LzA5LzAyIC0gRG9uJ3QgZm9yY2UgMzYtYnV0ZSBTQ1NJIGlucXVpcnksIGJ1dCBsZWF2ZSBp
biBhIGRlZmluZSBmb3IgYmFkbHkgYmVoYXZlZCBkZXZpY2VzLiAoSlNHKSAgIAorICoJMDIvMDQv
MDMgLSBGaXhlZCBhIFNNUCBkZWFkbG9jayAoZG9uJ3QgaG9sZCBzYnAyX2NvbW1hbmRfbG9jayB3
aGlsZSBjYWxsaW5nIHNicDJzY3NpX2NvbXBsZXRlX2NvbW1hbmQpLgorICoJCSAgIEFsc28gc2F2
ZS9yZXN0b3JlIGlycSBmbGFncyBpbiBzYnAyc2NzaV9jb21wbGV0ZV9jb21tYW5kICAtIFNhbmNo
byBEYXVza2FyZHQgPHNkYUBiZGl0LmRlPgorICoKICAqLwogCiAKQEAgLTI2MDUsMTMgKzI2MDgs
NiBAQAogCQkJfQogCiAJCQlTQlAyX09SQl9ERUJVRygiY29tcGxldGluZyBjb21tYW5kIG9yYiAl
cCIsICZjb21tYW5kLT5jb21tYW5kX29yYik7Ci0KLQkJCS8qCi0JCQkgKiBDb21wbGV0ZSB0aGUg
U0NTSSBjb21tYW5kCi0JCQkgKi8KLQkJCVNCUDJfREVCVUcoIkNvbXBsZXRpbmcgU0NTSSBjb21t
YW5kIik7Ci0JCQlzYnAyc2NzaV9jb21wbGV0ZV9jb21tYW5kKGhpLCBzY3NpX2lkLCBzY3NpX3N0
YXR1cywgU0NwbnQsIGNvbW1hbmQtPkN1cnJlbnRfZG9uZSk7Ci0JCQlTQlAyX09SQl9ERUJVRygi
Y29tbWFuZCBvcmIgY29tcGxldGVkIik7CiAJCX0KIAogCQkvKgpAQCAtMjYzNiw2ICsyNjMyLDIy
IEBACiAJfQogCiAJc2JwMl9zcGluX3VubG9jaygmaGktPnNicDJfY29tbWFuZF9sb2NrLCBmbGFn
cyk7CisKKworCWlmIChTQ3BudCkgeworCisJCS8qCisJCSAqIENvbXBsZXRlIHRoZSBTQ1NJIGNv
bW1hbmQuCisJCSAqCisJCSAqIE9ubHkgZG8gaXQgYWZ0ZXIgd2UndmUgcmVsZWFzZWQgdGhlIHNi
cDJfY29tbWFuZF9sb2NrLAorCQkgKiBhcyBpdCBtaWdodCBvdGhlcndpc2UgZGVhZGxvY2sgd2l0
aCB0aGUgCisJCSAqIGlvX3JlcXVlc3RfbG9jayAoaW4gc2JwMnNjc2lfcXVldWVjb21tYW5kKS4K
KwkJICovCisJCVNCUDJfREVCVUcoIkNvbXBsZXRpbmcgU0NTSSBjb21tYW5kIik7CisJCXNicDJz
Y3NpX2NvbXBsZXRlX2NvbW1hbmQoaGksIHNjc2lfaWQsIHNjc2lfc3RhdHVzLCBTQ3BudCwgY29t
bWFuZC0+Q3VycmVudF9kb25lKTsKKwkJU0JQMl9PUkJfREVCVUcoImNvbW1hbmQgb3JiIGNvbXBs
ZXRlZCIpOworCX0KKwogCXJldHVybihSQ09ERV9DT01QTEVURSk7CiB9CiAKQEAgLTI3NjEsMTAg
KzI3NzMsMTQgQEAKIAogLyoKICAqIFRoaXMgZnVuY3Rpb24gaXMgY2FsbGVkIGluIG9yZGVyIHRv
IGNvbXBsZXRlIGEgcmVndWxhciBTQlAtMiBjb21tYW5kLgorICoKKyAqIFRoaXMgY2FuIGJlIGNh
bGxlZCBpbiBpbnRlcnJ1cHQgY29udGV4dC4KICAqLwogc3RhdGljIHZvaWQgc2JwMnNjc2lfY29t
cGxldGVfY29tbWFuZChzdHJ1Y3Qgc2JwMnNjc2lfaG9zdF9pbmZvICpoaSwgc3RydWN0IHNjc2lf
aWRfaW5zdGFuY2VfZGF0YSAqc2NzaV9pZCwgdTMyIHNjc2lfc3RhdHVzLAogCQkJCSAgICAgIFNj
c2lfQ21uZCAqU0NwbnQsIHZvaWQgKCpkb25lKShTY3NpX0NtbmQgKikpCiB7CisJdW5zaWduZWQg
bG9uZyBmbGFnczsKKwogCVNCUDJfREVCVUcoInNicDJzY3NpX2NvbXBsZXRlX2NvbW1hbmQiKTsK
IAogCS8qCkBAIC0yODY0LDEzICsyODgwLDEzIEBACiAJICogVGVsbCBzY3NpIHN0YWNrIHRoYXQg
d2UncmUgZG9uZSB3aXRoIHRoaXMgY29tbWFuZAogCSAqLwogI2lmIExJTlVYX1ZFUlNJT05fQ09E
RSA8IEtFUk5FTF9WRVJTSU9OKDIsNSwwKQotCXNwaW5fbG9ja19pcnEoJmlvX3JlcXVlc3RfbG9j
ayk7CisJc3Bpbl9sb2NrX2lycXNhdmUoJmlvX3JlcXVlc3RfbG9jayxmbGFncyk7CiAJZG9uZSAo
U0NwbnQpOwotCXNwaW5fdW5sb2NrX2lycSgmaW9fcmVxdWVzdF9sb2NrKTsKKwlzcGluX3VubG9j
a19pcnFyZXN0b3JlKCZpb19yZXF1ZXN0X2xvY2ssZmxhZ3MpOwogI2Vsc2UKLQlzcGluX2xvY2tf
aXJxKGhpLT5zY3NpX2hvc3QtPmhvc3RfbG9jayk7CisJc3Bpbl9sb2NrX2lycXNhdmUoaGktPnNj
c2lfaG9zdC0+aG9zdF9sb2NrLGZsYWdzKTsKIAlkb25lIChTQ3BudCk7Ci0Jc3Bpbl91bmxvY2tf
aXJxKGhpLT5zY3NpX2hvc3QtPmhvc3RfbG9jayk7CisJc3Bpbl91bmxvY2tfaXJxcmVzdG9yZSho
aS0+c2NzaV9ob3N0LT5ob3N0X2xvY2ssZmxhZ3MpOwogI2VuZGlmCiAKIAlyZXR1cm47Cg==
--=====================_20544687==_--




