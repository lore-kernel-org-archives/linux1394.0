Message-ID: <41747547.2030106@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: libiec61883 update
References: <1093658780.8987.11.camel@localhost.localdomain>	 <20040924085304.0841987e.hvilleneuve@cvds.com>	 <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>	 <20040929001232.2faaf045.hugo@hugovil.com>	 <20041006004025.50067944.hugo@hugovil.com>	 <1097128768.3676.8.camel@localhost.localdomain>	 <20041007084837.6a623d44.hugo@hugovil.com>	 <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>	 <20041017124151.1d30f4d4.hugo@hugovil.com>	 <1098038977.5116.21.camel@localhost.localdomain>	 <41745E37.7030501@bitplanet.net> <1098149275.2547.10.camel@localhost.localdomain>
In-Reply-To: <1098149275.2547.10.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 18 19:02:01 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Hugo Villeneuve <hugo@hugovil.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
...
> Hmm, and what about these symbols declared in version.c? Are they really
> used anymore in a pkg-config world? If we keep them, exactly how are the
> two versions related; what does it exaclty mean?

Yeah, I don't know, I haven't seen them used anywhere.  In fact, I only 
learned about them when I looked at version.c today :)  They can 
probably go, and in fact, so can libraw1394.m4, see:

http://sourceforge.net/mailarchive/forum.php?thread_id=4066769&forum_id=5389

Also, I was rambling about a new raw1394 release a while ago, check

http://sourceforge.net/mailarchive/forum.php?thread_id=4087097&forum_id=5389

for some details that would be nice to include in the release.

cheers,
Kristian



