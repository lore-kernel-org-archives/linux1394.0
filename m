From: Manish Singh <manish.singh@oracle.com>
Subject: Re: [PATCH] sbp2 re-plug support
Message-ID: <20030320224229.GA28615@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <20030318093228.GA29593@control2.indigita.com>
Mime-Version: 1.0
In-Reply-To: <20030318093228.GA29593@control2.indigita.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 20 14:43:17 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: James Goodwin <jamesg@filanet.com>, linux1394-devel@lists.sourceforge.net

On Tue, Mar 18, 2003 at 01:32:35AM -0800, Jim Radford wrote:
>   o Currently any scsi command received during disconnect get
>     I/O errors, where I'm guessing we should return DID_BUS_BUSY
>     so that they just keep getting retried until we are re-plugged or 
>     timeout. I'm not sure how to do this.  Suggestions?

IIRC, that's not good enough, since the SCSI layer will give up after a
small number of retries even with DID_BUS_BUSY. You'd want to use
scsi_block/unblock_requests for the duration of the busy time (as I've
done in a previous patch posted to this list).

-Manish



