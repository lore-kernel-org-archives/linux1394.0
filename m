From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Do I have an IRM problem?
Message-ID: <NDBBLGIKBJENLAMOLFHGAEEGBOAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <LCEIIHMNDMMNBIKJGOEKOEFKDKAA.mattp@lsil.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 22 11:31:04 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matt Pujol <mattp@lsil.com>, Travis Griggs <tgriggs@keyww.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> Part of the bus reset handler should be to check for root
> (everytime),

Absolutely

> if not root it should send a phy config packet
> setting RHB and cause a bus reset.
>
If if if if if it has a good reason to do this, correct? I think it cannot
be quite that simple or Linux two PC's will just constantly thrash against
each other trying to be root.

When we did the 1394.1 spec (if we can refer to that work as a spec...) ;-)
there was a lot of consideration given to how a root is chosen. There is a
hierarchy of requirements that have to be met before ANY device attempts to
change who is root. It really got pounded into my head that all devices,
before they ever issue a Phy Config packet and issue a bus reset to change
who is going to be root, have to have a good reason. It's just not enough to
do it because you want to be root.

End of rant! ;-)

Of course, we're free here to do anything we want!!





