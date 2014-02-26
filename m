Date: Wed, 26 Feb 2014 14:28:50 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [PATCH v2 0/3] fix OHCI reset/LPS enable timing
Message-ID: <20140226192850.GE880@redhat.com>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
MIME-Version: 1.0
In-Reply-To: <1393340264-5537-1-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Feb 25, 2014 at 09:57:41AM -0500, Peter Hurley wrote:
> Stefan,
> 
> This v2 series which fixes the LSI FW323 register access failures
> separates the software_reset() into two versions:
> the original unmodified, software_reset(), which remains suitable for
> ohci_remove/ohci_suspend, and a new software_reset_enable() which now
> performs the entire sequence of
>  software reset => wait for reset => LPS enable => wait for LPS
> which is suitable for ohci_probe/ohci_resume.
> 
> software_reset_enable() disables interrupts for a maximum of 100 us;
> there is a possibility this will cause regressions with controllers
> that fail to respond within this time limit.
> 
> However, the reorganization of software_reset_enable() will now easily
> accommodate a second wait for reset with interrupts enabled.
> I left that behavior out in the hopes that it will not be necessary.
> 
> Jay,
> 
> Can you test this on your FW323 (I already did on mine) and verify
> this fixes the issue?

It definitely made the problem go away on my test machine, however
after about three hours of
	rmmod firewire-ohci ; modprobe firewire-ohci ; sleep 2
the machine suffered a softlockup.  On the other hand firewire_ohci
wasn't loaded at the time, and there are no firewire functions in the
backtraces, so I'm tempted to blame other untested code in that
kernel.

			-- JF



