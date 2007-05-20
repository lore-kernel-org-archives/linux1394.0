From: Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH] Fix/add raw1394 CONFIG_COMPAT code
Date: Sun, 20 May 2007 17:03:36 +0200
References: <20070507021447.GA22197@vana.vc.cvut.cz>
	<200705200155.26825.arnd@arndb.de>
	<464F900A.10900@s5r6.in-berlin.de>
In-Reply-To: <464F900A.10900@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200705201703.37561.arnd@arndb.de>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org, linux-kernel@vger.kernel.org

On Sunday 20 May 2007, Stefan Richter wrote:
> 
> > Note that this data structure only needs conversion on x86_64 and ia64, but
> > not on powerpc and other 64 bit architectures that align __u64 also in
> > 32 bit mode.
> 
> Is this conversion just unnecessary or actually harmful on ppc64 and others?

With the current patch, the compat_ioctl function does not handle the ppc32
version of the structure at all, so it's broken there, it would at least
need a 

	case RAW1394_IOC_GET_CYCLE_TIMER:
		err = raw1394_ioctl(NULL, file, cmd, arg);
		break;

	Arnd <><



