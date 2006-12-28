Message-ID: <4594095B.9050803@s5r6.in-berlin.de>
Date: Thu, 28 Dec 2006 19:13:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <59ad55d30612050746x82dd35du30f169e7529829c0@mail.gmail.com>
	<45940802.5000908@s5r6.in-berlin.de>
In-Reply-To: <45940802.5000908@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-user@lists.sourceforge.net

PS: Of course line breaks have to be omitted in the commands.

> How to clone the Linux1394 repo:
> $ git clone git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git linux1394
> 
> You shouldn't use the Linux1394 repo directly though. Instead, clone
> Linus' tree or any Linus based tree and pull deltas from
> linux1394-2.6.git against Linus' latest pre-release into a working
> branch. For example:
> $ git clone git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux-2.6.git linux-2.6
> $ cd linux-2.6/
> $ git branch linux1394
> $ git fetch git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git +master:linux1394
> $ git branch test master
> $ git checkout test
> $ git pull . linux1394

-- 
Stefan Richter
-=====-=-==- ==-- ===--
http://arcgraph.de/sr/



