content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: [patch] rawiso buffer leak
Message-ID: <EDA0386667E99A4CAC673109B023D2B65E12AF@exnswn2-syd.nexus.csiro.au>
From: <Keith.Bengston@csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 25 18:03:43 2005
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: scjody@modernduck.com
Cc: linux1394-devel@lists.sourceforge.net

>>I'm not convinced you've got this part right.

You're right - it's wrong in the padding department. It's simple to fix, bu=
t I'd like to see it run on my test system and have it ride through some pa=
cket buffer overflows before I resubmit. That will take a day. I actually t=
hought I was  running the patch on the test machine, but, well, oops... it =
was slightly different code.

-Keith



