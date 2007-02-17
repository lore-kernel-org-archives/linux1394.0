Message-ID: <45D775BA.60002@s5r6.in-berlin.de>
Date: Sat, 17 Feb 2007 22:38:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Juju isochronous receive
References: <59ad55d30702161432p2f0f0829g707880a4f3104946@mail.gmail.com>
	<45D6CAE9.6000900@joow.be>
In-Reply-To: <45D6CAE9.6000900@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> Kristian Høgsberg wrote:
>> I'm attaching two examples, recv-iso and send-iso, which are somewhat
>> hacky examples of using the ioctl interface.
> 
> I can't seem to find these...

Me neither...


BTW, I compile-tested the updates and put them into my 2.6.20 based
quilt tree and the backports for 2.6.19.3 or later and 2.6.18.6 or later:
http://me.in-berlin.de/~s5r6/linux1394/updates/2.6.18.y/
http://me.in-berlin.de/~s5r6/linux1394/updates/2.6.19.y/
http://me.in-berlin.de/~s5r6/linux1394/updates/2.6.20/

Instructions are, as always, in
http://me.in-berlin.de/~s5r6/linux1394/updates/.
If the patches.tar.bz2 version of these kits is downloaded and the
ieee1394 portions are commented out in the series file, the kits apply
also to virtually any other 2.6.{18,19} kernels. I thought about
providing separate kits for linux1394 and juju but was too lazy to do so
so far. BTW, would anybody want git trees of the backports?

(I will push the update to linux1394-2.6.git#master RSN after more review.)
-- 
Stefan Richter
-=====-=-=== --=- =---=
http://arcgraph.de/sr/



