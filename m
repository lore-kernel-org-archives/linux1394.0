Subject: Re: libraw1394 compatibility with ieee1394 brach linux-2.4
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021230175511.45855.qmail@web13707.mail.yahoo.com>
References: <20021230175511.45855.qmail@web13707.mail.yahoo.com>
Message-Id: <1041303705.2181.167.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 30 19:12:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg Mekkes <mekkes2020@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2002-12-30 at 12:55, Greg Mekkes wrote:
> Is libraw1394 trunk compatible with ieee1394 branch linux-2.4?

No. It contains new features not in the linux-2.4 branch. 

> Or do I have to use a libraw1394 dated prior to the ieee1394
> trunk becoming 2.5 only, which I believe is libraw1394-97?

Just use released libraw1394 0.9.0 with the the 2.4 branch for now, and
use the trunks of both libraw1394 and ieee1394 in parallel for kernel
2.5. 

> The general form of this question is - how do I keep my
> 2.4 ieee1394 system current and up to date. 
> I would much appreciate any clarification, thanks.

There have been very few changes required in libraw1394 since the 0.9.0
outside of new features. So, you are safe tracking the ieee1394 2.4
branch or kernel.org releases using the existing libraw1394.

Now, there are new features that are quite useful that were in the Weihs
branches that do work on 2.4, and it is possible to run a certain
revision of ieee1394 from subversion trunk with libraw1394 from trunk to
get these new features. I myself am using rev 675, which is a little
over a month old. 

If there comes a need for these features in 2.4, or if there is
significant delay in the kernel 2.6 release, then we can branch and
merge changes (albeit many manual cleanups may be required at this
point) as needed. 






