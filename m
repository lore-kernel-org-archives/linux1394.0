From: Ben Collins <bcollins@debian.org>
Subject: Re: Call for patches
Message-ID: <20040405212059.GC1466@phunnypharm.org>
References: <20040405201350.24104.qmail@web80508.mail.yahoo.com> <20040405210926.GA1466@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040405210926.GA1466@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  5 14:34:08 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dmitry Torokhov <dtor_core@ameritech.net>
Cc: linux1394-devel@lists.sourceforge.net

> +			dma_trm_tasklet((unsigned long d));

Of course this should be (unsigned long)d

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



