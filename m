Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
From: Bernard Leach <leachbj@bouncycastle.org>
In-Reply-To: <41C7E0D4.6010207@informatik.uni-bremen.de>
References: <20041220015320.GO21288@stusta.de>
	 <41C694E0.8010609@informatik.uni-bremen.de>
	 <20041220175156.GW21288@stusta.de>
	 <1103576759.1252.93.camel@krustophenia.net>
	 <e2e1047f04122013493f5b0151@mail.gmail.com>
	 <41C7E0D4.6010207@informatik.uni-bremen.de>
Message-Id: <1103619970.8788.12.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 21 01:13:04 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Cc: girish wadhwani <girish.wadh@gmail.com>, Lee Revell <rlrevell@joe-job.com>, Adrian Bunk <bunk@stusta.de>, bcollins@debian.org, Arne Caspari <arnem@informatik.uni-bremen.de>

The basis for removal of these exports was an alledged policy that
states unless there is at least one known opensource (GPL?) driver that
uses them they should not exist.  (I hope that paraphrase captured the
essence of the previous statements).

If this policy is as stated then its clearly short sighted.  If the
kernel is simply (the kernel and) the set of interfaces that support the
_existing_ drivers then that is all it will ever be.  I'm not saying
that is impossible for a driver writer to construct new interfaces that
their driver will require but I would suggest that in most cases this is
an unreasonable requirement.

APIs are a mechanism to export functionality from a particular
black-box, does it make sense that the constructor of that black-box
defines this API or some poor sod who has been given that black box on a
Friday afternoon and asked to deliver a driver on Monday?

Anyhow I think Ben has made it quite clear that this API exists for a
reason.

My point would be that waving some arbitrary policy around like the holy
grail does nothing to build a better kernel.

cheers,
bern.





