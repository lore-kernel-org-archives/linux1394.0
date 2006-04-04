From: Greg KH <greg@kroah.com>
Subject: Re: [stable] [PATCH] sbp2: fix spinlock recursion
Message-ID: <20060404221318.GH6150@kroah.com>
References: <tkrat.11bf8809a766b402@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.11bf8809a766b402@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  4 15:15:08 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linus Torvalds <torvalds@osdl.org>, Jody McIntyre <scjody@modernduck.com>, linux1394-devel@lists.sourceforge.net, stable@kernel.org, linux-kernel@vger.kernel.org

On Sat, Apr 01, 2006 at 09:11:41PM +0200, Stefan Richter wrote:
> sbp2util_mark_command_completed takes a lock which was already taken by
> sbp2scsi_complete_all_commands.  This is a regression in Linux 2.6.15.
> Reported by Kristian Harms at
> https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=187394
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

queued to -stable, thanks.

greg k-h




