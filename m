From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: libiec61883 update
In-reply-to: <1098149275.2547.10.camel@localhost.localdomain>
Message-id: <20041021225526.263311eb.hugo@hugovil.com>
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_wGv3HakeyGUMbcDipd2+4g)"
References: <1093658780.8987.11.camel@localhost.localdomain>
 <20040924085304.0841987e.hvilleneuve@cvds.com>
 <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
 <20040929001232.2faaf045.hugo@hugovil.com>
 <20041006004025.50067944.hugo@hugovil.com>
 <1097128768.3676.8.camel@localhost.localdomain>
 <20041007084837.6a623d44.hugo@hugovil.com>
 <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>
 <20041017124151.1d30f4d4.hugo@hugovil.com>
 <1098038977.5116.21.camel@localhost.localdomain>
 <41745E37.7030501@bitplanet.net>
 <1098149275.2547.10.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 21 20:01:33 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: krh@bitplanet.net, linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.

--Boundary_(ID_wGv3HakeyGUMbcDipd2+4g)
Content-type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable

On Mon, 18 Oct 2004 21:27:55 -0400
Dan Dennedy <dan@dennedy.org> wrote:

> On Mon, 2004-10-18 at 20:22 -0400, Kristian H=F8gsberg wrote:
>=20
> > If you're doing a new libraw1394 release, please consider bumping the=20
> > release to at least 1.1.0.  The current release tarball version is=20
> > 0.10.1 I believe, but the configure.in file says it's 1.0.0 and this is=
=20
> > what's used in the generated pkg-config file and version.c.  Bumping th=
e=20
> > version like that will probably look odd, but it's the only way to clea=
r=20
> > up the version mess that's in libraw1394 now.
>=20
> yes, a new release is very imminent. Thanks for the version suggestion,
> I agree. I also need to bump the libtool versions. Hmmm, the signature
> change on raw1394_iso_recv_init() is going to break all backwards
> compatibility on the interface. I also seem to recall some complaints
> about the CFLAGS in configure.ac from a distro packager.=20

Hi,

  It's me who suggested to remove "-O2" in CFLAGS, in both libiec61883 (don=
e) and libraw1394 :)

  I'm including a patch to move all the auxiliary configuration files (conf=
ig.guess, config.sub, etc) to the "config" directory, in order to clean up =
the root of the project. If you agree to these changes, maybe we can do the=
 same for libiec61883.

  ChangeLog:

-Added required ChangeLog file to remove warning when running autogen.sh
 Maybe the content of NEWS could be moved to the ChangeLog file. In NEWS, o=
nly
 put the date of the release, with a note saying to see ChangeLog for detai=
ls.
-Put configuration files under the "config" directory to clean-up
 root directory (modified configure.ac and autogen.sh).
 Make sure you have libtool 1.5 or better to regenerate files correctly (ve=
rsions
 of libtool before 1.5 only scan configure.in and not configure.ac for auxi=
liary directory).
-Removed libraw1394.m4 from Makefile.am as suggested in recent emails.
-Added more complete clean and maintainer-clean commands to all Makefiles

  Hugo Villeneuve.


--=20
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------

--Boundary_(ID_wGv3HakeyGUMbcDipd2+4g)
Content-type: application/octet-stream; name=new-config.patch
Content-transfer-encoding: base64
Content-disposition: attachment; filename=new-config.patch

ZGlmZiAtdXIgcjEzOS9NYWtlZmlsZS5hbSBuZXcvTWFrZWZpbGUuYW0KLS0tIHIxMzkvTWFrZWZp
bGUuYW0JMjAwNC0xMC0yMSAyMjozMDowOC4wMDAwMDAwMDAgLTA0MDAKKysrIG5ldy9NYWtlZmls
ZS5hbQkyMDA0LTEwLTE5IDAwOjU2OjExLjAwMDAwMDAwMCAtMDQwMApAQCAtMiwxMyArMiwyMiBA
QAogCiBTVUJESVJTID0gc3JjIHRvb2xzIGRvYyBkZWJpYW4KIAotYWNsb2NhbGRpciA9IEBkYXRh
ZGlyQC9hY2xvY2FsCi1hY2xvY2FsX0RBVEEgPSBsaWJyYXcxMzk0Lm00CitBQ0xPQ0FMID0gYWNs
b2NhbCAtSSAkKGFjX2F1eF9kaXIpCisKKyNhY2xvY2FsZGlyID0gQGRhdGFkaXJAL2FjbG9jYWwK
KyNhY2xvY2FsX0RBVEEgPSBsaWJyYXcxMzk0Lm00CiAKIHBrZ2NvbmZpZ2RpciA9IEBsaWJkaXJA
L3BrZ2NvbmZpZwogcGtnY29uZmlnX0RBVEEgPSBsaWJyYXcxMzk0LnBjCiAKLUVYVFJBX0RJU1Qg
PSBsaWJyYXcxMzk0Lm00IGxpYnJhdzEzOTQucGMKK0VYVFJBX0RJU1QgPSBsaWJyYXcxMzk0LnBj
CisKK0NMRUFORklMRVMgPSAqfgorCitNQUlOVEFJTkVSQ0xFQU5GSUxFUyA9ICQoQ0xFQU5GSUxF
UykgTWFrZWZpbGUuaW4gYWNsb2NhbC5tNCBjb25maWd1cmUgY29uZmlnLmguaW4gc3RhbXAtaC5p
biBcCisgICAgICAgICAgICAgICAgICAgICAgICQoYWNfYXV4X2RpcikvZGVwY29tcCAkKGFjX2F1
eF9kaXIpL2luc3RhbGwtc2ggJChhY19hdXhfZGlyKS9taXNzaW5nIFwKKyAgICAgICAgICAgICAg
ICAgICAgICAgJChhY19hdXhfZGlyKS9ta2luc3RhbGxkaXJzICQoYWNfYXV4X2RpcikvY29uZmln
Lmd1ZXNzIFwKKyAgICAgICAgICAgICAgICAgICAgICAgJChhY19hdXhfZGlyKS9jb25maWcuc3Vi
ICQoYWNfYXV4X2RpcikvbHRtYWluLnNoCiAKIGRvYzogcHNkb2MgcGRmZG9jIGh0bWxkb2MKIApk
aWZmIC11ciByMTM5L2F1dG9nZW4uc2ggbmV3L2F1dG9nZW4uc2gKLS0tIHIxMzkvYXV0b2dlbi5z
aAkyMDA0LTEwLTIxIDIyOjMwOjA4LjAwMDAwMDAwMCAtMDQwMAorKysgbmV3L2F1dG9nZW4uc2gJ
MjAwNC0xMC0yMSAyMjowOToxNy4wMDAwMDAwMDAgLTA0MDAKQEAgLTExLDYgKzExLDggQEAKIFRF
U1RfVFlQRT0tZgogRklMRT1zcmMva2VybmVsLXJhdzEzOTQuaAogCitBQ0xPQ0FMX0ZMQUdTPSIk
QUNMT0NBTF9GTEFHUyAtSSBjb25maWciCisKIERJRT0wCiAKIChhdXRvY29uZiAtLXZlcnNpb24p
IDwgL2Rldi9udWxsID4gL2Rldi9udWxsIDI+JjEgfHwgewpAQCAtNDYsNyArNDgsOSBAQAogfQog
CiBjYXNlICRDQyBpbgotKnhsYyB8ICp4bGNcICogfCAqbGNjIHwgKmxjY1wgKikgYW1fb3B0PS0t
aW5jbHVkZS1kZXBzOzsKKyAgICAgICAgKnhsYyB8ICp4bGNcICogfCAqbGNjIHwgKmxjY1wgKikK
KyAgICAgICAgICAgICAgICBhbV9vcHQ9LS1pbmNsdWRlLWRlcHMKKyAgICAgICAgICAgICAgICA7
OwogZXNhYwogCiBhY2xvY2FsICRBQ0xPQ0FMX0ZMQUdTCkBAIC01Niw3ICs2MCw3IEBACiAjIG9w
dGlvbmFsbHkgZmVhdHVyZSBhdXRvaGVhZGVyCiAoYXV0b2hlYWRlciAtLXZlcnNpb24pICA8IC9k
ZXYvbnVsbCA+IC9kZXYvbnVsbCAyPiYxICYmIGF1dG9oZWFkZXIKIAotYXV0b21ha2UgLWEgJGFt
X29wdCAtLWNvcHkKK2F1dG9tYWtlIC0tYWRkLW1pc3NpbmcgLS1jb3B5ICRhbV9vcHQKIGF1dG9j
b25mCiBjZCAkT1JJR0RJUgogCmRpZmYgLXVyIHIxMzkvY29uZmlndXJlLmFjIG5ldy9jb25maWd1
cmUuYWMKLS0tIHIxMzkvY29uZmlndXJlLmFjCTIwMDQtMTAtMjEgMjI6MzA6MDguMDAwMDAwMDAw
IC0wNDAwCisrKyBuZXcvY29uZmlndXJlLmFjCTIwMDQtMTAtMTkgMDE6MDM6MDMuMDAwMDAwMDAw
IC0wNDAwCkBAIC0xLDExICsxLDE4IEBACiAjIHByb2Nlc3MgdGhpcyBmaWxlIHdpdGggYXV0b2Nv
bmYgdG8gZ2V0IGEgY29uZmlndXJlIHNjcmlwdAogCi1BQ19JTklUKE1ha2VmaWxlLmFtKQotQU1f
SU5JVF9BVVRPTUFLRShsaWJyYXcxMzk0LCAxLjAuMCkKK0FDX0lOSVQobGlicmF3MTM5NCwgMS4w
LjApCitBQ19DT05GSUdfQVVYX0RJUihjb25maWcpCitBQ19DT05GSUdfU1JDRElSKHNyYy9yYXcx
Mzk0LmgpCiBBTV9DT05GSUdfSEVBREVSKGNvbmZpZy5oKQorZG5sIENoZWNraW5nIGlmIHRoZSBO
RVdTIGZpbGUgaGFzIGJlZW4gdXBkYXRlZCB0byByZWZsZWN0IHRoZSBjdXJyZW50IHZlcnNpb24u
CitBTV9JTklUX0FVVE9NQUtFKGNoZWNrLW5ld3MpCiAKK2RubCBUZXN0aW5nIHRoZSBDIGNvbXBp
bGVyLgogQUNfUFJPR19DQwotQU1fUFJPR19MSUJUT09MCisKK2RubCBBZGRpbmcgbGlidG9vbCBz
dXBwb3J0CitBQ19QUk9HX0xJQlRPT0wKKwogQUNfUFJPR19JTlNUQUxMCiAKIEFDX0NIRUNLX1NJ
WkVPRih2b2lkICosIDgpCkBAIC0yMCw3ICsyNyw3IEBACiBBQ19TVUJTVChsdF9tYWpvcikKIEFD
X1NVQlNUKGx0X3JldmlzaW9uKQogQUNfU1VCU1QobHRfYWdlKQotCitBQ19TVUJTVChhY19hdXhf
ZGlyKQogCiBDRkxBR1M9JHtDRkxBR1M6LSItV2FsbCAtTzIifQogQUNfT1VUUFVUKFsKZGlmZiAt
dXIgcjEzOS9kZWJpYW4vTWFrZWZpbGUuYW0gbmV3L2RlYmlhbi9NYWtlZmlsZS5hbQotLS0gcjEz
OS9kZWJpYW4vTWFrZWZpbGUuYW0JMjAwNC0xMC0yMSAyMjozMDoxMy4wMDAwMDAwMDAgLTA0MDAK
KysrIG5ldy9kZWJpYW4vTWFrZWZpbGUuYW0JMjAwNC0xMC0xOSAwMDo0MDo0My4wMDAwMDAwMDAg
LTA0MDAKQEAgLTgsMyArOCw3IEBACiAJbGlicmF3MTM5NC5wb3N0aW5zdC5pbgkJCVwKIAlsaWJy
YXcxMzk0LXBvdGF0by5wb3N0aW5zdC5pbgkJXAogCWxpYnJhdzEzOTQtZGV2LmRvY3MKKworQ0xF
QU5GSUxFUyAgICAgPSAqfgorCitNQUlOVEFJTkVSQ0xFQU5GSUxFUyA9IE1ha2VmaWxlLmluCmRp
ZmYgLXVyIHIxMzkvZG9jL01ha2VmaWxlLmFtIG5ldy9kb2MvTWFrZWZpbGUuYW0KLS0tIHIxMzkv
ZG9jL01ha2VmaWxlLmFtCTIwMDQtMTAtMjEgMjI6MzA6MTYuMDAwMDAwMDAwIC0wNDAwCisrKyBu
ZXcvZG9jL01ha2VmaWxlLmFtCTIwMDQtMTAtMTkgMDA6Mzk6NDIuMDAwMDAwMDAwIC0wNDAwCkBA
IC02LDEwICs2LDEwIEBACiAKICMgbGlicmF3MTM5NCBkb2Nib29rIGRvY3VtZW50YXRpb24KIAot
Q0xFQU5GSUxFUyA9IGxpYnJhdzEzOTQuYXV4IGxpYnJhdzEzOTQuZHZpIGxpYnJhdzEzOTQubG9n
IGxpYnJhdzEzOTQub3V0IFwKK0NMRUFORklMRVMgPSAqfiBsaWJyYXcxMzk0LmF1eCBsaWJyYXcx
Mzk0LmR2aSBsaWJyYXcxMzk0LmxvZyBsaWJyYXcxMzk0Lm91dCBcCiAJbGlicmF3MTM5NC50ZXgg
bGlicmF3MTM5NC5wZGYKIAotTUFJTlRBSU5FUkNMRUFORklMRVMgPSBsaWJyYXcxMzk0LnBzCitN
QUlOVEFJTkVSQ0xFQU5GSUxFUyA9IE1ha2VmaWxlLmluIGxpYnJhdzEzOTQucHMKIAogbWFpbnRh
aW5lci1jbGVhbi1sb2NhbDoKIAlybSAtcmYgbGlicmF3MTM5NApkaWZmIC11ciByMTM5L3NyYy9N
YWtlZmlsZS5hbSBuZXcvc3JjL01ha2VmaWxlLmFtCi0tLSByMTM5L3NyYy9NYWtlZmlsZS5hbQky
MDA0LTEwLTIxIDIyOjMwOjIwLjAwMDAwMDAwMCAtMDQwMAorKysgbmV3L3NyYy9NYWtlZmlsZS5h
bQkyMDA0LTEwLTE5IDAwOjQwOjE4LjAwMDAwMDAwMCAtMDQwMApAQCAtMTksMyArMTksNyBAQAog
CiAjIGhlYWRlcnMgdG8gYmUgaW5zdGFsbGVkCiBwa2dpbmNsdWRlX0hFQURFUlMgPSByYXcxMzk0
LmggY3NyLmggaWVlZTEzOTQuaAorCitDTEVBTkZJTEVTICAgICA9ICp+CisKK01BSU5UQUlORVJD
TEVBTkZJTEVTID0gTWFrZWZpbGUuaW4KZGlmZiAtdXIgcjEzOS90b29scy9NYWtlZmlsZS5hbSBu
ZXcvdG9vbHMvTWFrZWZpbGUuYW0KLS0tIHIxMzkvdG9vbHMvTWFrZWZpbGUuYW0JMjAwNC0xMC0y
MSAyMjozMDoyMy4wMDAwMDAwMDAgLTA0MDAKKysrIG5ldy90b29scy9NYWtlZmlsZS5hbQkyMDA0
LTEwLTE5IDAwOjQwOjMyLjAwMDAwMDAwMCAtMDQwMApAQCAtMiwzICsyLDcgQEAKICMgdGVzdGxp
YnJhdwogYmluX1BST0dSQU1TID0gdGVzdGxpYnJhdyBzZW5kaXNvIGR1bXBpc28KIExEQUREID0g
Li4vc3JjL2xpYnJhdzEzOTQubGEKKworQ0xFQU5GSUxFUyAgICAgPSAqfgorCitNQUlOVEFJTkVS
Q0xFQU5GSUxFUyA9IE1ha2VmaWxlLmluCg==

--Boundary_(ID_wGv3HakeyGUMbcDipd2+4g)--



