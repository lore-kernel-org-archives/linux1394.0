From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: Add GASP support
Message-ID: <20030226212011.GZ3919@phunnypharm.org>
References: <1046286381.20328.1791.camel@stevek> <20030226195449.GX3919@phunnypharm.org> <1046290340.20328.1800.camel@stevek> <20030226204934.GY3919@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030226204934.GY3919@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 13:22:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

> 
> Well, I could still use video1394 with the patch. Problem is that it is
> impossible for nodemgr to successfully probe devices with your patch
> applied (I backed out your patch and things went back to normal). It
> always complains about a quadlet transaction error.
> 

I moved the irm duties call to after the node_probe call in knodemgrd.
This seems to have fixed my problem.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



