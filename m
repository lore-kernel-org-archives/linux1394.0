Subject: Re: image capture and hubs
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030620154214.3796e204.billfink@mindspring.com>
References: <LCEIIHMNDMMNBIKJGOEKKEICDMAA.matt.pujol@lsil.com>
	<200306181721.49592.Daniel.A.Christian@NASA.gov>
	<20030618211736.33b83385.billfink@mindspring.com>
	<200306191510.48364.Daniel.A.Christian@NASA.gov> 
	<20030620154214.3796e204.billfink@mindspring.com>
Message-Id: <1056139038.9714.7186.camel@stevek>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-dI7kU9jKb412DjwaPEi9"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 20 12:58:03 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Daniel.A.Christian@NASA.gov, mattp@lsil.com, Linux1394dev <linux1394-devel@lists.sourceforge.net>

--=-dI7kU9jKb412DjwaPEi9
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Please tryout the attached patch.  I think it'll fix your problem.  This
patch applies against revision 966 of the linux-2.4 branch.  If it works
for you, I'll apply it to SVN.  Hopefully, this patch will work and
there'll be no more need for "hitting the reset button" in gscanbus and
hoping to get lucky.



-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com

--=-dI7kU9jKb412DjwaPEi9
Content-Disposition: attachment; filename=cm.patch
Content-Type: text/x-patch; name=cm.patch; charset=ISO-8859-1
Content-Transfer-Encoding: base64

SW5kZXg6IGllZWUxMzk0X2NvcmUuYw0KPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0KLS0tIGllZWUxMzk0X2NvcmUuYwko
cmV2aXNpb24gOTY2KQ0KKysrIGllZWUxMzk0X2NvcmUuYwkod29ya2luZyBjb3B5KQ0KQEAgLTQ2
Nyw3ICs0NjcsNyBAQA0KIAkJcmV0dXJuIC1FTk9NRU07DQogDQogCXBhY2tldC0+aG9zdCA9IGhv
c3Q7DQotCXBhY2tldC0+aGVhZGVyX3NpemUgPSAxNjsNCisJcGFja2V0LT5oZWFkZXJfc2l6ZSA9
IDg7DQogCXBhY2tldC0+ZGF0YV9zaXplID0gMDsNCiAJcGFja2V0LT5leHBlY3RfcmVzcG9uc2Ug
PSAwOw0KIAlwYWNrZXQtPm5vX3dhaXRlciA9IDA7DQpAQCAtNDgyLDcgKzQ4Miw2IEBADQogDQog
CXBhY2tldC0+Z2VuZXJhdGlvbiA9IGdldF9ocHNiX2dlbmVyYXRpb24oaG9zdCk7DQogDQotCUhQ
U0JfREVCVUcoIlNlbmRpbmcgUEhZIGNvbmZpZ3VyYXRpb24gcGFja2V0IChJIGhvcGUpLi4uIik7
DQogCWlmICghaHBzYl9zZW5kX3BhY2tldChwYWNrZXQpKSB7DQogCQlyZXR2YWwgPSAtRUlOVkFM
Ow0KIAkJZ290byBmYWlsOw0KSW5kZXg6IG5vZGVtZ3IuYw0KPT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0KLS0tIG5vZGVt
Z3IuYwkocmV2aXNpb24gOTY2KQ0KKysrIG5vZGVtZ3IuYwkod29ya2luZyBjb3B5KQ0KQEAgLTEy
NDIsMTIgKzEyNDIsMTIgQEANCiAJLyogSWYgdGhlcmUgaXMgbm8gYnVzIG1hbmFnZXIgdGhlbiB3
ZSBzaG91bGQgc2V0IHRoZSByb290IG5vZGUncw0KIAkgKiBmb3JjZV9yb290IGJpdCB0byBwcm9t
b3RlIGJ1cyBzdGFiaWxpdHkgcGVyIHRoZSAxMzk0DQogCSAqIHNwZWMuICg4LjQuMi42KSAqLw0K
LQlpZiAoaG9zdC0+YnVzbWdyX2lkID09IDB4M2YgJiYgaG9zdC0+bm9kZV9jb3VudCA+IDEpDQor
CWlmIChob3N0LT5idXNtZ3JfaWQgPT0gMHhmZmZmICYmIGhvc3QtPm5vZGVfY291bnQgPiAxKQ0K
IAl7DQogCQl1MTYgcm9vdF9ub2RlID0gaG9zdC0+bm9kZV9jb3VudCAtIDE7DQotCQlzdHJ1Y3Qg
bm9kZV9lbnRyeSAqbmUgPSBocHNiX25vZGVpZF9nZXRfZW50cnkoaG9zdCwgcm9vdF9ub2RlKTsN
CisJCXN0cnVjdCBub2RlX2VudHJ5ICpuZSA9IGZpbmRfZW50cnlfYnlfbm9kZWlkKGhvc3QsIHJv
b3Rfbm9kZSB8IExPQ0FMX0JVUyk7DQogDQotCQlpZiAobmUtPmJ1c29wdC5jbWMpDQorCQlpZiAo
bmUgJiYgbmUtPmJ1c29wdC5jbWMpDQogCQkJaHBzYl9zZW5kX3BoeV9jb25maWcoaG9zdCwgcm9v
dF9ub2RlLCAtMSk7DQogCQllbHNlIHsNCiAJCQlIUFNCX0RFQlVHKCJUaGUgcm9vdCBub2RlIGlz
IG5vdCBjeWNsZSBtYXN0ZXIgY2FwYWJsZTsgIg0K

--=-dI7kU9jKb412DjwaPEi9--




