From: Ben Collins <bcollins@debian.org>
Subject: Re: Discrepancy between info on the site and TODO/source code in subversion: Is SBP-2 Multi-LUN  supported?
Message-ID: <20030705152335.GS502@phunnypharm.org>
References: <00a401c34312$30df03a0$0100a8c0@CC714782A>
Mime-Version: 1.0
In-Reply-To: <00a401c34312$30df03a0$0100a8c0@CC714782A>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  5 09:46:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dima Rasnitsyn <rasnitsyn@comcast.net>
Cc: linux1394-devel@lists.sourceforge.net

>         /*
>          * Until we handle multiple luns, just return selection time-out
>          * to any IO directed at non-zero LUNs
>          */

> So is multi-lun (and in particular PowerFile jukebox) currently supported?

Yes, it is supported. The comment is misleading. What it should say is
that we ignore LUN probing from the SCSI layer since our LUN support
uses individual SCSI ID's per LUN.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



