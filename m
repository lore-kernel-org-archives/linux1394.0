Subject: MIN() vs. min() usage [was: Re: some notes on eth1394 testing]
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030626153048.GQ8208@phunnypharm.org>
References: <A11077E28200D51182EA00D0B775525306A57F16@xin02.india.hp.com>
	<20030626134439.GN8208@phunnypharm.org>
	<1056645350.26642.7745.camel@stevek> 
	<20030626153048.GQ8208@phunnypharm.org>
Message-Id: <1056669710.9714.7819.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 16:23:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Ben,
I noticed that you used "MIN()" in revision 971 of eth1394.c.  Is there
a reason to use "MIN()" over the "min()" macro defined in
linux/kernel.h?

Just curious, thanks.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




