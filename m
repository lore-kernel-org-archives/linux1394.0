Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
From: Arjan van de Ven <arjan@infradead.org>
In-Reply-To: <20041220132012.GA6046@localhost>
References: <20041220015320.GO21288@stusta.de>
	 <41C694E0.8010609@informatik.uni-bremen.de>
	 <1103544944.4133.7.camel@laptopd505.fenrus.org>
	 <20041220132012.GA6046@localhost>
Message-Id: <1103704157.4131.5.camel@laptopd505.fenrus.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 22 00:30:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Mon, 2004-12-20 at 14:20 +0100, Arne Caspari wrote:
> Reply to the mail from Arjan van de Ven (arjan@infradead.org):
> 
> > On Mon, 2004-12-20 at 10:01 +0100, Arne Caspari wrote:
> > > Adrian,
> > > 
> > > Some of these symbols are used by the open source driver "video-2-1394" 
> > > ( http://sourceforge.net/projects/video-2-1394 ).
> > 
> > 
> > are you going to submit that driver for inclusion any time soon ?
> 
> What would be the benefit if I do so? 

you get a lot more eyes on the code; other people help adjusting your
code to new apis etc etc

> I have no access to linux1394 SVN or kernel repositories 
> so I can only support the version on sourceforge. 

well.. you do have access to the kernel one basically; just submit well
isolated patches to akpm/linus and they'll show up in a not-too-long
time....






