From: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Subject: Re: Subversion
References: <20040610114126.25907.qmail@web41504.mail.yahoo.com>
In-Reply-To: <20040610114126.25907.qmail@web41504.mail.yahoo.com>
MIME-Version: 1.0
Message-Id: <200406101437.45828.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 10 05:38:12 2004
Content-Type: text/plain;
  charset="windows-1252"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

Am Thursday 10 June 2004 13:41 schrieb loom raymond:
> The http subversion page seems to be down,
> http://www.linux1394.org/viewcvs/ dose any one have
> the same problem

Yeah, looks like the repository is damaged or locked?

~#> svn checkout svn://svn.linux1394.org/ieee1394/trunk/ ieee1394
svn: Berkeley DB error while opening 'nodes' table for 
filesystem /home/svn/ieee1394/db:
Cannot allocate memory

CC to the devel list, I suppose they are the only ones who can fix this ;-)

Andreas



