From: Ben Collins <bcollins@debian.org>
Subject: Re: debugging IEEE1394
Message-ID: <20021016192911.GV5613@phunnypharm.org>
References: <3DA94CE9.3020409@mobileye.com> <20021013210535.GB1002@phunnypharm.org> <3DAD6F5E.9000209@mobileye.com> <20021016135719.GQ5613@phunnypharm.org> <3DAD8E2A.3060208@mobileye.com> <20021016161014.GS5613@phunnypharm.org> <3DAD9CCB.4010305@mobileye.com>
Mime-Version: 1.0
In-Reply-To: <3DAD9CCB.4010305@mobileye.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 16 12:30:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Eyal Bagon <eyal@mobileye.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Oct 16, 2002 at 07:07:23PM +0200, Eyal Bagon wrote:
> hello
> 
> it seems that we are getting closer - I received :
> 
> <7>ohci1394_0: Received OHCI evt_* error 0x3
> <3>ieee1394: ConfigROM quadlet transaction error for node 00:1023
> 
> where should I look next ?

Looks like you are hitting a device that needs to be enabled. We've seen
this before. Check the list for a patch.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



