From: Ben Collins <bcollins@debian.org>
Subject: Re: CSR1212 Image generation
Message-ID: <20030630131837.GV501@phunnypharm.org>
References: <200306301023.58702.fgretief@sun.ac.za>
Mime-Version: 1.0
In-Reply-To: <200306301023.58702.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 07:35:21 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Retief <fgretief@sun.ac.za>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, linux1394-devel@lists.sourceforge.net

> Summary of changes in patch:
> o Replaced printk with PRINT. Userspace uses printf and kernel uses printk.

I've said this before, I'd really like that csr1212 be mute and not
print anything. It should be able to return a value to the caller that
it can deduce the problem and decide whether to output a message.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



