From: Ben Collins <bcollins@debian.org>
Subject: Re: hang on everything past 2.4.20
Message-ID: <20040301221514.GJ1078@phunnypharm.org>
References: <1078176495.1943.6.camel@eclerk.csail.mit.edu>
Mime-Version: 1.0
In-Reply-To: <1078176495.1943.6.camel@eclerk.csail.mit.edu>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 14:33:23 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Wolfe <jwolfe@graphics.csail.mit.edu>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Mar 01, 2004 at 04:28:15PM -0500, Jonathan Wolfe wrote:
> Hi all,
> 
> Has anyone experienced hanging with simple capture from a webcam (I've
> tried iBot and the ADS Pyro) in versions past what is included in
> 2.4.20?
> 
> I have tried simply running Coriander to view the video stream in order
> to test new versions of the driver, but they all seem to hang the
> machine.
> 
> I just tried 2.6.4-rc1 and I was able to receive from the camera but the
> minute I tried to display also I get a solid hang.

I've heard this, but so far no one has been willing to go revision by
revision through the linux-2.4 branch of our repo and nail down exactly
which change caused the problem.

Are you willing?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



