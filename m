From: Ben Collins <bcollins@debian.org>
Subject: Re: eth1394 goes down a lot
Message-ID: <20030206072628.GD523@phunnypharm.org>
References: <F467qzdqWZ5xIK8Vs4z00011c48@hotmail.com>
Mime-Version: 1.0
In-Reply-To: <F467qzdqWZ5xIK8Vs4z00011c48@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  5 23:28:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Cougle <dcougle@hotmail.com>
Cc: Linux1394-devel@lists.sourceforge.net

On Wed, Feb 05, 2003 at 10:24:25PM -0600, David Cougle wrote:
> ok, i have direct connect and internet sharing working through eth1394 now, 
> w/2.4.20
> 
> unfortunately, it seems to go down a lot, so i have to ifconfig eth1 down, 
> rmmod eth1394, ifconfig eth1 up, ifup eth1... sometimes on one computer, 
> sometimes on the other, or sometimes on both.
> 
> any ideas?

Yeah. Read the eth1394 help in the config. It is _VERY_ experimental.
Don't expect it to work very well. If you want to help out with that
problem, be prepared to do some coding.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



