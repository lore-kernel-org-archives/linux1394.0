From: =?iso-8859-1?Q?Carsten_K=FCbler?= <kuebler@ira.uka.de>
Subject: AW: Problems with new rawISO - API.
Message-ID: <JLEJKDDDJJPLMPDKAIMOAEACCBAA.kuebler@ira.uka.de>
MIME-Version: 1.0
In-Reply-To: <1038319870.19638.267.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 09:10:03 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: "Linux1394-Devel@Lists.   Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

> > I tried to use the new raw1394 iso API. I use the attached two
> programs from
> > this mailinglist.
>
> Your problem is the use of start_on_cycle, second parameter to
> raw1394_iso_xmit_start() in ISOPutter.c. Change it from 50 to -1, and it
> iterates.
Thanks, but the ISOGetter doesn't receive a package, because the sender
(ISOPutter.c)
prints

iterate
In handler
iterate
In Handler
Dropped packets!
iterate
In Handler
Dropped packets!
iterate
In Handler
Dropped packets!
iterate
In Handler
Dropped packets!
...

Only the first call of the handler generates no dropped packets. dumpiso
receives no iso package.
Changing irq_interval to -1 in both recv_init() and xmit_init() doesn't
solve the problem

Thanks
  Carsten




