Message-ID: <47F102AB.5050303@fias.uni-frankfurt.de>
Date: Mon, 31 Mar 2008 17:26:35 +0200
From: Sohrab Saeb <saeb@fias.uni-frankfurt.de>
MIME-Version: 1.0
Subject: problem with installation
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

Dear Dan,

I've just downloaded the latest version of libraw1394 and I want to
install it on my system. I don't have root access to my system but I
have a home directory on the network where I'm supposed to install the
library.
I run these commands:
./configure
make
make install

All commands apparently work, but the "make install" command stops with
this error message:

/usr/bin/install: cannot create regular file
`/usr/local/lib/libraw1394.so.8.2.0': Permission denied

I'm new in Linux and I don't know where I should make a change. I would
really appreciate your help.

Thanks in advance and best regards,
Sohrab
-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.6 (GNU/Linux)
Comment: Using GnuPG with Mozilla - http://enigmail.mozdev.org

iD8DBQFH8QKrL+84LhSjAbARAuWsAKCdQT2kko+g9UqWlMRS2fyLbyHiSQCgr4yf
mwuQsoYLlQM4YJDxeIyzQRU=
=H19J
-----END PGP SIGNATURE-----



