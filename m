From: Olaf Hering <olh@suse.de>
Subject: Re: [PATCH] signed mismatch in trunk/ieee1394_core.h
Message-ID: <20030615142651.GA4900@suse.de>
References: <20030615100623.GB8846@suse.de> <20030615130940.GE542@hopper.phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030615130940.GE542@hopper.phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 15 07:27:20 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Sun, Jun 15, Ben Collins wrote:

> On Sun, Jun 15, 2003 at 12:06:23PM +0200, Olaf Hering wrote:
> > The -fsigned-char flag has been removed in 2.5.
> > 
> > drivers/ieee1394/ieee1394_transactions.c: In function `hpsb_free_tlabel':
> > drivers/ieee1394/ieee1394_transactions.c:179: warning: comparison is always false due to limited range of data type
> 
> Hrmm...I don't like the looks of this. Why would -fsigned-char be
> removed, and what arch is showing this warning?

just grep yourself: grep -r signed-char .
Its all gone in 2.5, arch/ppc/Makefile

-- 
USB is for mice, FireWire is for men!



