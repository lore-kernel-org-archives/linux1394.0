Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then
	hard freeze ( lockup on CPU0)
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030417015209.1da13235.philippe.gramoulle@mmania.com>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com>
	<20030415160530.2520c61c.akpm@digeo.com>
	<20030416004933.GI16706@phunnypharm.org>
	<20030416184528.19c20372.philippe.gramoulle@mmania.com>
	<1050514375.589.1843.camel@stevek>
	<20030417003031.2b603167.philippe.gramoulle@mmania.com>
	<1050536111.1899.2246.camel@stevek> 
	<20030417015209.1da13235.philippe.gramoulle@mmania.com>
Message-Id: <1050541342.1903.2387.camel@stevek>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-glL3boSJ4YWL8WYwI+Fe"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 18:03:14 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe =?ISO-8859-1?Q?Gramoull=E9?= <philippe.gramoulle@mmania.com>
Cc: Ben Collins <bcollins@debian.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

--=-glL3boSJ4YWL8WYwI+Fe
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

On Wed, 2003-04-16 at 16:52, Philippe Gramoull=E9 wrote:
>=20
>   | If this message repeats rapidly under recent 2.5.*, then there is a
>   | problem with initiating a bus reset and forcing the local node to be
>   | root.
>=20
>=20
> Well with 2.6.57-mm3 + latest SVN checkout, it has about 1 such line per =
second=20
> in my logs as soon as i turn on my DV Camcorder.

If you're feeling brave, could you try this patch out?  In theory, it
should send a PHY configuration packet that should clear the force_root
bit of all other nodes except for the local node.  If this fixes the
continuous "resetting..." message then a maybe a more generic, cleaned
up fix is in order.  Basically, my theory is that some node (your camera
maybe) has its force_root bit set in its PHY.  By sending this packet,
all remote PHYs should have their force_root bit cleared and the local
PHY's force_root bit should be set.

>   | this problem.  Does anyone, who understands the PHY chip, know if it
>   | automatically sends the appropriate PHY packet when this bit is set? =
 If
>   | not, we may need to add code to send it.
>   |=20
>   | If anyone can answer the one question I posed above, I'd greatly
>   | appreciate it.
>=20
> I'll happily let someone else answer :)
>=20

If this quick hack fixes this problem, then that'll answer my question.=20
If this doesn't fix the problem, then either there is a problem with my
little hack, or there is another problem that I can't quite figure out
yet.

Thanks,
--=20
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com

--=-glL3boSJ4YWL8WYwI+Fe
Content-Disposition: attachment; filename=phy_config.patch
Content-Type: text/x-patch; name=phy_config.patch; charset=ISO-8859-1
Content-Transfer-Encoding: base64

SW5kZXg6IG5vZGVtZ3IuYw0KPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0KLS0tIG5vZGVtZ3IuYwkocmV2aXNpb24gODY3
KQ0KKysrIG5vZGVtZ3IuYwkod29ya2luZyBjb3B5KQ0KQEAgLTE0OTcsNiArMTQ5Nyw0MSBAQA0K
IAkJICAgJmJjLCBzaXplb2YocXVhZGxldF90KSk7DQogfQ0KIA0KKw0KK3N0YXRpYyB2b2lkIFBI
WV90ZXN0X3BhY2tldChzdHJ1Y3QgaHBzYl9ob3N0ICpob3N0KQ0KK3sNCisJc3RydWN0IGhwc2Jf
cGFja2V0ICpwYWNrZXQ7DQorDQorCXBhY2tldCA9IGFsbG9jX2hwc2JfcGFja2V0KDApOw0KKwlp
ZiAoIXBhY2tldCkNCisJCXJldHVybjsNCisNCisJcGFja2V0LT5ob3N0ID0gaG9zdDsNCisJcGFj
a2V0LT5oZWFkZXJfc2l6ZSA9IDE2Ow0KKwlwYWNrZXQtPmRhdGFfc2l6ZSA9IDA7DQorCXBhY2tl
dC0+ZXhwZWN0X3Jlc3BvbnNlID0gMDsNCisJcGFja2V0LT5ub193YWl0ZXIgPSAwOw0KKwlwYWNr
ZXQtPnR5cGUgPSBocHNiX3JhdzsNCisJcGFja2V0LT5oZWFkZXJbMF0gPSBOT0RFX0lEX1RPX05P
REUoaG9zdC0+bm9kZWlkKSA8PCAyNCB8IDEgPDwgMjM7DQorCXBhY2tldC0+aGVhZGVyWzFdID0g
fnBhY2tldC0+aGVhZGVyWzBdOw0KKw0KKwlwYWNrZXQtPmdlbmVyYXRpb24gPSBnZW5lcmF0aW9u
Ow0KKw0KKwlIUFNCX0RFQlVHKCJTZW5kaW5nIFBIWSBjb25maWd1cmF0aW9uIHBhY2tldCAoSSBo
b3BlKS4uLiIpOw0KKwlpZiAoIWhwc2Jfc2VuZF9wYWNrZXQocGFja2V0KSkgew0KKwkJcmV0dmFs
ID0gLUVJTlZBTDsNCisJCWdvdG8gZmFpbA0KKwl9DQorDQorCWRvd24oJnBhY2tldC0+c3RhdGVf
Y2hhbmdlKTsNCisJZG93bigmcGFja2V0LT5zdGF0ZV9jaGFuZ2UpOw0KKwlyZXR2YWwgPSBocHNi
X3BhY2tldF9zdWNjZXNzKHBhY2tldCk7DQorDQorZmFpbDoNCisJZnJlZV9ocHNiX3BhY2tldChw
YWNrZXQpOw0KK30NCisNCisNCiAvKiBXZSBuZWVkIHRvIGVuc3VyZSB0aGF0IGlmIHdlIGFyZSBu
b3QgdGhlIElSTSwgdGhhdCB0aGUgSVJNIG5vZGUgaXMgY2FwYWJsZSBvZg0KICAqIGV2ZXJ5dGhp
bmcgd2UgY2FuIGRvLCBvdGhlcndpc2UgaXNzdWUgYSBidXMgcmVzZXQgYW5kIHRyeSB0byBiZWNv
bWUgdGhlIElSTQ0KICAqIG91cnNlbHZlcy4gKi8NCkBAIC0xNTE3LDYgKzE1NTIsOSBAQA0KIAkJ
LyogVGhlIHJvb3Qgbm9kZSBkb2VzIG5vdCBoYXZlIGEgdmFsaWQgQlJPQURDQVNUX0NIQU5ORUwN
CiAJCSAqIHJlZ2lzdGVyIGFuZCB3ZSBkbywgc28gcmVzZXQgdGhlIGJ1cyB3aXRoIGZvcmNlX3Jv
b3Qgc2V0ICovDQogCQlIUFNCX0RFQlVHKCJSZW1vdGUgcm9vdCBpcyBub3QgSVJNIGNhcGFibGUs
IHJlc2V0dGluZy4uLiIpOw0KKw0KKwkJUEhZX3Rlc3RfcGFja2V0KGhvc3QpOw0KKw0KIAkJaHBz
Yl9yZXNldF9idXMoaG9zdCwgTE9OR19SRVNFVF9GT1JDRV9ST09UKTsNCiAJCXJldHVybiAwOw0K
IAl9DQo=

--=-glL3boSJ4YWL8WYwI+Fe--




