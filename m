Message-ID: <20090619104753.32478.qmail@stuge.se>
Date: Fri, 19 Jun 2009 12:47:53 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [patch libraw1394-2] src/makefile.am expects FW_DIR to be set,
	but configure only sets it if given --with-fw-dir
References: <4A34D635.5010500@gmail.com>
	<27dd34e60906182317x44d9c20t53500249ae055802@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <27dd34e60906182317x44d9c20t53500249ae055802@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> > that INCLUDES is only set if --with-fw-dir was specified.
> 
> Amazing how long something little like this can slip through the
> cracks. The patch is applied to public git tree now.

Great! Thanks! It would help us Gentoo users if there was also a
release with this fixed, because releases feel easier to get into
the package system. Could I ask for one? :)


//Peter



