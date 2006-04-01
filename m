From: Andrew Morton <akpm@osdl.org>
Subject: Re: [PATCH] sbp2: fix spinlock recursion
Message-Id: <20060401165241.5989d67f.akpm@osdl.org>
In-Reply-To: <tkrat.11bf8809a766b402@s5r6.in-berlin.de>
References: <tkrat.11bf8809a766b402@s5r6.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  1 16:54:05 2006
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: torvalds@osdl.org, stable@kernel.org, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, scjody@modernduck.com

Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>
> @@ -2540,6 +2537,7 @@ static int sbp2scsi_abort(struct scsi_cm
>   				command->Current_done(command->Current_SCpnt);
>   			}
>   		}
>  +		spin_unlock_irqrestore(&scsi_id->sbp2_command_orb_lock, flags);

This changes the call environment for all implementations of
->Current_done().  Are they all safe to call under this lock?



