Message-ID: <01f401c28a97$b1cb4a20$1548a93f@TECH1>
From: "Shawn Ramsey" <shawn@cpl.net>
References: <3DD0B928.3000900@attbi.com> <3DD0C2CB.E98DBABD@digeo.com> <01a201c28a8e$398fa6e0$1548a93f@TECH1> <20021112215822.GB492@phunnypharm.org>
Subject: Re: ieee1394 drivers?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 12 14:12:09 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

> On Tue, Nov 12, 2002 at 12:58:12PM -0800, Shawn Ramsey wrote:
> > svn log co http://svn.linux1394.org/linux1394/trunk/ ieee1394
> > svn: Path is not a working copy directory
> > svn: svn_wc_entry: /home/shawn is not a working copy directory
>
> "svn co ..." nor "svn log co ..."
>

svn checkout http://svn.linux1394.org/linux1394/trunk/ ieee1394


Is that correct? I get this when I do that :

[root@news root]# svn checkout http://svn.linux1394.org/linux1394/trunk/
ieee139
4
svn: RA layer request failed
svn: PROPFIND of /: 405 Method Not Allowed








