Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
From: Alan Cox <alan@localhost>
In-Reply-To: <20041220132012.GA6046@localhost>
References: <20041220015320.GO21288@stusta.de>
	 <41C694E0.8010609@informatik.uni-bremen.de>
	 <1103544944.4133.7.camel@laptopd505.fenrus.org>
	 <20041220132012.GA6046@localhost>
Message-Id: <1103553354.30268.14.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 20 07:41:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: Arjan van de Ven <arjan@infradead.org>, linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

On Llu, 2004-12-20 at 13:20, Arne Caspari wrote:
> > are you going to submit that driver for inclusion any time soon ?
> 
> What would be the benefit if I do so? I have no access to linux1394 SVN or kernel repositories so I can only support the version on sourceforge. 

Everyone can submit patches to the kernel tree. If your driver is open
source and you and your customers would benefit from having it just work
out of the box with distributions please consider submitting it. It also
helps maintainability because it becomes obvious when something will
break your driver and people can code accordingly (or submit fixes that
also fix up your driver code).

Alan




