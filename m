From: Ben Collins <bcollins@debian.org>
Subject: Re: failed selfid check in ieee1394_core will only trigger recovery 2 0 times from driver start
Message-ID: <20030717205657.GK1171@phunnypharm.org>
References: <46C6A213F79E1D4DA73AB018C2CF615813D265@deatcsstrmsx03.wins.fb.sony.de>
Mime-Version: 1.0
In-Reply-To: <46C6A213F79E1D4DA73AB018C2CF615813D265@deatcsstrmsx03.wins.fb.sony.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 17 14:01:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Tiedemann, Stephen" <tiedemann@sony.de>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

On Thu, Jul 17, 2003 at 10:31:00PM +0200, Tiedemann, Stephen wrote:
> Hi all,
> 
> the hpsb_selfid_complete() logic in ieee1394_core.c tries to recover from a
> failed 
> selfid check by issuing a new bus reset. The number of resets is limited to
> 20 but 
> currently this limit applies to the lifetime of the driver as the counter
> host->reset_retries
> gets never reset to zero. In earlier code the value was reset within
> function 
> hpsb_check_cycle_master() but this was removed in version 893 with a patch
> from
> Steve Kinneberg to support sending PHY config packets.

Fixed the problem with reset_retries. Thanks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



