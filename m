From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: ieee1394 drivers?
Message-ID: <20021112180200.A18828@morpheus>
References: <3DD0B928.3000900@attbi.com> <3DD0C2CB.E98DBABD@digeo.com> <01a201c28a8e$398fa6e0$1548a93f@TECH1> <20021112215822.GB492@phunnypharm.org> <01f401c28a97$b1cb4a20$1548a93f@TECH1>
Mime-Version: 1.0
In-Reply-To: <01f401c28a97$b1cb4a20$1548a93f@TECH1>; from shawn@cpl.net on Tue, Nov 12, 2002 at 02:05:59PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 12 15:03:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Shawn Ramsey <shawn@cpl.net>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

* Shawn Ramsey (shawn@cpl.net) wrote:
> svn checkout http://svn.linux1394.org/linux1394/trunk/ ieee1394

Ben I think there is something wrong in the linux1394
repository. libraw is working fine, but I can't even run 
'svn up' in the ieee1394 repository:

svn: Berkeley DB error
svn: REPORT request failed on /repo/trunk
svn: 
Berkeley DB error while opening environment for filesystem /home/svn/ieee1394/db:
Permission denied

pointing a web browser to http://svn.linux1394.org/linux1394/
gives the same error

Dan



