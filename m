Reply-To: <jamesg@uroam.com>
From: "James Goodwin" <jamesg@uroam.com>
Subject: Re: multiple LUN support?
Message-ID: <OLEAJILPACPICKCLJJHCEEKCDHAA.jamesg@uroam.com>
MIME-Version: 1.0
In-Reply-To: <E18sTWj-00048Y-00@sc8-sf-list2.sourceforge.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 10 13:06:35 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>, "Dan@Dennedy. Org" <dan@dennedy.org>, iowa@gmx.net

> On Mon, Mar 10, 2003 at 10:17:59AM -0500, Dan Dennedy wrote:
> > Thanks for raising the issue again. My current client has a Powerfile
> > DVD changer they would like me to get working--at a lower priority to
> > some other tasks, though. I don't have any more information to add at
> > the moment, however.
>
> [Ben] I just downloaded the sbp2 spec and I think I may get some time to
mess
> with this issue.

fyi... The sbp2 driver currently has all the necessary hooks to support this
(I think). The part that is missing is the nodemgr portion. The nodemgr
needs to be able to deal with multiple unit directories. There was a
hack/patch to nodemgr floating around a long time ago, where we were able to
support a multi-LUN DVD jukebox (well, I never saw it, but the guy had it
working).    =)

Cheers,
--James





