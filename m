Subject: Re: [libiec61883] amdtp receive using the rawiso API
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20041206230837.60b638fd.hugo@hugovil.com>
References: <20041205232033.748587fa.hugo@hugovil.com>
	 <22310.64.6.108.100.1102370548.squirrel@www.dennedy.org>
	 <20041206230837.60b638fd.hugo@hugovil.com>
Message-Id: <1102394426.6743.40.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  6 20:47:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-12-06 at 23:08 -0500, Hugo Villeneuve wrote:
> The length is Ok, as well as the CIP headers. Some of the data
> quadlets are Ok (the ones starting with 0x42), but I don't know
> where the ones starting with 0xFF are coming from...

hmm. are you sure you do not have multiple transmissions happening on
the same channel?

> I may have to look into raw1394 to see where the problem is.

I would think that should not be necessary. 
I realized after sending the earlier message that I can test this myself
from one machine to another using PCM data.





