From: Ben Collins <bcollins@debian.org>
Subject: Re: missing cpu_to_le32
Message-ID: <20030823001511.GI475@phunnypharm.org>
References: <0F88EBFA1ECDAB429C6E2500803A109611CE42@exchange.ttcdas.com>
Mime-Version: 1.0
In-Reply-To: <0F88EBFA1ECDAB429C6E2500803A109611CE42@exchange.ttcdas.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 22 17:19:48 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alberto Perez <APerez@TTCDAS.com>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Aug 22, 2003 at 10:55:46AM -0400, Alberto Perez wrote:
> File ohci1394.c
> Function ohci_iso_recv_start 
> line "cmd->control |= DMA_CTL_WAIT;" 
> regards,

Are these things you just guessed at or what? A little explanation and a
real patch would go a lot further than a line number and a two word
description.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



