Message-Id: <200405182047.i4IKl6lr020677@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 2.6.5 broken?
In-Reply-To: <40A94B81.4080500@key.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 18 13:48:03 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: tgriggs@key.net
Cc: linux1394-devel@lists.sourceforge.net

On 17 May, Travis Griggs wrote:
> Are there known problems with the 2.6.5 driver code?

AFAIK, all 1394 driver revisions for 2.[56] have problems (known
and unknown...), though the current drivers from linux1394.org
contain less known problems than those released with kernel
2.6.5.

> 2.6.6 isn't really an option for us, it's got some broken second 
> hd stuff in it.

Do you refer to sbp2 or to something unrelated to ieee1394?
In the latter case, try the newest drivers from the repo. If you
want to implant them into 2.6.5, you probably need to revert
patch Rev 1206 which renamed CLEAR_BITMAP to bitmap_zero.
-- 
Stefan Richter
-=====-=-=-- -=-= =--=-
http://arcgraph.de/sr/




