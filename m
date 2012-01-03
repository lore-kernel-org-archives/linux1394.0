Date: Tue, 3 Jan 2012 22:29:07 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 and libiec61883 tarballs back on kernel.org
Message-ID: <20120103222907.0b416432@stein>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=PGP-SHA1;
	boundary="Sig_/ElzENT1CU99yW4CriksPDcI";
	protocol="application/pgp-signature"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

--Sig_/ElzENT1CU99yW4CriksPDcI
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable

Hi all,

it took longer than necessary, but now the source release tarballs of
libraw1394 v0.5...v2.0.7 and libiec61883 v1.0.0...v1.2.0 are finally
available at their former place at kernel.org again:

    ftp://ftp.kernel.org/pub/linux/libs/ieee1394/
    http://www.kernel.org/pub/linux/libs/ieee1394/
    https://www.kernel.org/pub/linux/libs/ieee1394/

There is a general change of policies and processes at kernel.org:
Uploaded files are no longer gpg-signed by a daemon at kernel.org but by
the person who uploaded them.  Only signatures for the original *.tar files
are installed at kernel.org.  This means that you first need to uncompress
a downloaded file before you can verify its authenticity, e.g.:

    $ wget ftp://ftp.kernel.org/pub/linux/libs/ieee1394/libiec61883-1.2.0.t=
ar.{xz,sign}
    $ xz -d libiec61883-1.2.0.tar.xz
    $ gpg --verify libiec61883-1.2.0.tar.sign

The tarballs at above URLs are the same as the ones that were there before
the kernel.org break-in last year, i.e. I did not generate new ones.  I did
not have own backups of all of them though; I had to collect some of them
from stale kernel.org FTP mirrors.  I verified their contents against git
checkouts of the respective versions though.

A pro pos:
  - Since wiki.kernel.org is still read-only, and with it the ToDo list of
    ieee1394.wiki.kernel.org, I entered the open issues of libraw1394 at
    https://redmine.user.in-berlin.de/projects/libraw1394/issues now.
    This one is read-only for you all too, so just post any issue reports
    to the mailing list.  Or better yet, post patches. :-)
  - libraw1394.git is still only two commits ahead of v2.0.7, but I should
    get a v2.0.8 release out sooner than later (with the usual loose
    semantics of "soon").
  - As before, libiec61883 is maintained by Dan; I am just his proxy for
    file upload to kernel.org.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D=3D-- ---=3D ---=3D=3D
http://arcgraph.de/sr/

--Sig_/ElzENT1CU99yW4CriksPDcI
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (GNU/Linux)

iQIcBAEBAgAGBQJPA3MoAAoJEHnzb7JUXXnQo6gQAN9iFoHRrO/dpwiau34Ysz60
EDqZmx+FNsnRDeO1yEJgQiujCaSR+anxo0nGIHFgpSTc+I0F22/nwSEurbS5ZHFd
rfGNltaxabZwOEDldvX3Ks25PsRzlI1ETg3QnTSnyLMNPb/oiz1I9nbMmLOIjvon
PmMCBgbNHLeF80EJxB1XIMI1dNvH57EDfYv2sP2A8zNV/P6HB1RTy9zXmuH1flax
xwk8PkEwZvdPaB5BZ+9CyxjNFz3iadWH2eC/gvBtutVf024/iv6qwCryWD5sT9an
lG1xk2pCEGzP5FpWsEzzjll0aAy2+RuYSSJTS55hC6aStHXBSD+PIe4tdIvwrIuE
esaemoE+b0VcUTr9mH7JHBAdt4Pmhmc+dx65fnaiJesvlsfJhTyFZLbHtPzdgncS
PCeXYtOM/fyURE6/kJ6FxL+ewbwaLR3+GWxtTNxvoSCVIMVX+8DlFIDLhrwI8hUD
FLQMyk9PL4ZyEFU5MFrjeyJPlTPzivHtP/cVhdHPgvVzyoZcS7YYQoQxdWCOl4VK
iw/8asOumzIFwzqFyh4qz/p3v73lPxCqBqAQ4QeJPTiV/hZ4Y/xVqRnxC8tldGSS
VSTLVs3VhEzaYvXGM8j6XAQr1S6LT7n0olsn28fkjjxlDuc+w1LtGOKfeh2W5Da+
ssKVy1WaJclJsnx26G1/
=LH9/
-----END PGP SIGNATURE-----

--Sig_/ElzENT1CU99yW4CriksPDcI--



