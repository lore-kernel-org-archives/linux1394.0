From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: What happened to raw1394_iso_xmit_init?!?!
Message-ID: <20030228194733.A28429@morpheus>
References: <3E5EA4BB.7020507@keyww.com> <20030228010432.A26467@morpheus> <3E5F917C.5090407@keyww.com> <20030228170509.GZ21100@phunnypharm.org> <3E5F98E5.2040303@keyww.com> <1046470590.2042.11.camel@kino.dennedy.org> <20030228183007.A28169@morpheus> <3E5FF78B.4000103@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E5FF78B.4000103@keyww.com>; from tgriggs@keyww.com on Fri, Feb 28, 2003 at 03:58:03PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 16:48:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
> I'd be fine using an older version for now, it worked before. I just 
> don't know how to determine what versions to step back to. I didn't keep 
> track of "the last known working versions". And I don't know how to get 
> the web interface to svn to tell me. :(

try:

ieee1394   trunk rev 752
libraw1394 trunk rev 102

These are the last "known good" revs I worked on.

I am about half-way through the rawiso backport. When that is finished
you will be able to use either ieee1394 trunk or ieee1394 linux-2.4
branch together with the latest libraw.

Regards,
Dan



