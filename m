Subject: Re: What happened to raw1394_iso_xmit_init?!?!
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3E5F98E5.2040303@keyww.com>
References: <3E5EA4BB.7020507@keyww.com> <20030228010432.A26467@morpheus>
	 <3E5F917C.5090407@keyww.com> <20030228170509.GZ21100@phunnypharm.org>
	 <3E5F98E5.2040303@keyww.com>
Message-Id: <1046470590.2042.11.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 14:18:20 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-02-28 at 12:14, Travis Griggs wrote:

> "Our system", I'm not sure what you mean. If you mean the driver and 
> associate libraries, then as Dan said, there is apparently no 2.4 branch 
> of libraw right now. Which means there is no system for 2.4 right now 
> (again, if libraw is to be included in what you define as a "system").

The current release version of libraw1394 0.9 works on the linux-2.4
branch; you just don't get to play with any new features. Otherwise, if
you do want to play with features, it is rather difficult to put the
pieces together. You'll have to use a revision of libraw1394 from
Subversion prior to the rawiso merge in order to use the Manfred Weihs
stuff like configROM modifications and address range-mapping. To use
rawiso on kernel 2.4, you need to grab an old revision of ieee1394/trunk
prior to many kernel 2.5 changes and possibly revert some, or you have
to backport the rawiso code to the linux-2.4 branch. I agree, it's not
fun, and I have not had much time to help.





