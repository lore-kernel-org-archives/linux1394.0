From: Ben Collins <bcollins@debian.org>
Subject: Re: static 2.4.21-rc1-cset-1.1122-to-1.1137 oops
Message-ID: <20030427010944.GT2774@phunnypharm.org>
References: <20030426173207.GA5296@suse.de> <20030426185214.GA7649@suse.de> <20030427002301.GO2774@phunnypharm.org> <20030427004547.GA15588@suse.de> <20030427005001.GQ2774@phunnypharm.org> <20030427011516.GA16787@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030427011516.GA16787@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 18:28:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

> sbp2_add_host host c05b0000 host->pdev c0371c00
> sbp2scsi_detect host c0651c18 host-pdev 00000000

Hmm...can you check the address of &hi->sht in sbp2_add_host and the
address of tpnt in sbp2scsi_detect?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



