From: Willem Riede <l1394@riede.org>
Subject: Re: OOPS - Kernel 2.4.19 ( stock) ieee1394 rev 694 - repeatable
Message-ID: <20021129213410.GL3664@linnie.riede.org>
Reply-To: l1394@riede.org
References: <1038597723.3de7be5bbf03a@62.49.7.243>
Mime-Version: 1.0
In-Reply-To: <1038597723.3de7be5bbf03a@62.49.7.243>; from chris@localhost on Fri, Nov 29, 2002 at 14:22:03 -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 29 13:35:03 2002
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 2002.11.29 14:22 Christopher Moore wrote:
> 
> 
> Hi, 
> 
> I have a repeatable OOPS. It seems to be when the sbp2 
> module exits after a failed write to a tape drive. 
> The interesting bit is: 
> ieee1394: sbp2: Logged out of SBP-2 device 
> ieee1394: sbp2: sbp2_module_exit: couldn't unregister 
> scsi driver 
> st0: Error 10000 (sugg. bt 0x0, driver bt 0x0, host bt 
> 0x1). 
> 
> Can any of the maintainers see whether this is an 1394 
> or SCSI problem? 

Note, that in the error message the "host" byte is non-zero.
In your case the host is sbp2, and the scsi subsystem simply
reports what sbp2 tells it, so I suspect an ieee1394 problem...

Regards, Willem Riede.



