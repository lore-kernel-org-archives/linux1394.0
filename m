From: Ben Collins <bcollins@debian.org>
Subject: Re: your mail
Message-ID: <20030106012440.GH10180@hopper.phunnypharm.org>
References: <20030105202132.A13244@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030105202132.A13244@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan  5 17:26:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Jan 05, 2003 at 08:21:32PM -0500, Dan Maas wrote:
> Hi Ben - Manfred and I agree that removing the old iso API was a bit
> premature since pcilynx does not support rawiso yet. We need to back
> out the very last changes to both ieee1394 and libraw1394 (rev 735 and
> 99, respectively). What is the best way to do this in SVN?

There's no automated way. Just get a diff for 735 (svn diff -r734:735 >
temp.diff) apply it with -R and commit.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



