From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
Message-ID: <20030528223516.GU4123@phunnypharm.org>
References: <E19L9Xz-0006jm-00@bristol.phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <E19L9Xz-0006jm-00@bristol.phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 16:29:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: kberg@linux1394.org

On Wed, May 28, 2003 at 06:37:27PM -0400, SVN User wrote:
> Author: kberg
> Date: 2003-05-28 18:37:25 -0400 (Wed, 28 May 2003)
> New Revision: 941

Revert this asap. Those values are used by sbp2 for maxrec-to-speed, not
generic ieee1394 conversions.

The name of the static should probably be changed and put back in sbp2.h
(my mistake), but the values are correct.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



