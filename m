From: Georg Nikodym <georgn@somanetworks.com>
Subject: Re: Problem with ohci1394/sbp2
Message-Id: <20030922105608.529c4669.georgn@somanetworks.com>
In-Reply-To: <1063909274.1253.12.camel@festa.omgwallhack.org>
References: <1063909274.1253.12.camel@festa.omgwallhack.org>
Mime-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
 micalg="pgp-sha1"; boundary="Multipart_Mon__22_Sep_2003_10_56_08_-0400_3W=.TOzomg7=cBhS"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 22 07:57:22 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Julian Blake Kongslie <jblake@omgwallhack.org>
Cc: bcollins@debian.org, linux-kernel <linux-kernel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

--Multipart_Mon__22_Sep_2003_10_56_08_-0400_3W=.TOzomg7=cBhS
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Thu, 18 Sep 2003 11:21:14 -0700
Julian Blake Kongslie <jblake@omgwallhack.org> wrote:

[data elided...]

> I cannot access the drive - it is not shown in /proc/scsi/scsi, there
> are no devices for it in /dev/scsi.
> 
> I am running without ACPI, without APIC, with APM, on a
> single-processor Intel Pentium 3 machine.

I have similar problems (in that at some point, the kernel decides it
cannot talk to the disk).  I have a similar config except that I do not
compile any of the 1394 stuff as modules.

> This drive works perfectly in 2.4.22, and in Windows.

Ditto (but that I don't run Windows).  This problem has sent me back to
2.6.0-test4 (where my FW works).

-g

--Multipart_Mon__22_Sep_2003_10_56_08_-0400_3W=.TOzomg7=cBhS
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.2.3 (GNU/Linux)

iD8DBQE/bw2LoJNnikTddkMRAomSAJ9iaUPYDlftkMqY+cjAUNCC2kvfLACfWihd
1JTZHYaHKvbJV9NemKscFGk=
=1j3w
-----END PGP SIGNATURE-----

--Multipart_Mon__22_Sep_2003_10_56_08_-0400_3W=.TOzomg7=cBhS--



