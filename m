From: Isaac Claymore <clay@exavio.com.cn>
Subject: Re: non-working hack for sbp2 logout (ipod)
Message-ID: <20040422131700.GA16772@exavio.com.cn>
References: <1082581561.2827.5.camel@heat> <20040422005350.GW3647@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040422005350.GW3647@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 22 06:16:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: "Jeffrey W. Baker" <jwbaker@acm.org>, linux1394-devel@lists.sourceforge.net

On Wed, Apr 21, 2004 at 08:53:50PM -0400, Ben Collins wrote:
> On Wed, Apr 21, 2004 at 02:06:01PM -0700, Jeffrey W. Baker wrote:
> > I horked this up to allow me to log out of my ipod without a modular
> > SBP2.  This is desirable as the ipod will keep spinning as long as the
> > host is logged in.
> > 
> > The patch doesn't work, it OOPSes.  But I got tired of playing with it
> > and maybe someone on this list will take it from here.
> 
> Your hack is uneeded. Just do this:
> 
> echo 1 /sys/bus/ieee1394/devices/<node-unitdir/ignore_driver
> 

Thanks for this tip, I've added it to a small writing about using iPod on Linux
at my Blog site. It's here:

http://clay.biti9711.com/?q=node/view/31

Folks playing iPods on Linux may have a look at it, and share your
tips/experiences by commenting(anonymous is OK).


-- 

Regards, Isaac
()  ascii ribbon campaign - against html e-mail
/\                        - against microsoft attachments




