From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Hanging on 2.4.21-pre7 ?
Message-ID: <20030416113829.A31493@morpheus>
References: <Pine.LNX.4.53.0304151817400.9447@nemesis.cs.yorku.ca>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.53.0304151817400.9447@nemesis.cs.yorku.ca>; from hogue@cs.yorku.ca on Tue, Apr 15, 2003 at 06:35:12PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 08:39:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net

* Andrew Hogue (hogue@cs.yorku.ca) wrote:
> Ever since we upgraded to the new PC, my camera capture program will hang
> while streaming data.  It happens sporadically.  And if I attempt to
> 'kill' the process when this happens, the entire machine hangs and needs
> to be rebooted.

I assume you are using video1394 for capture?

Is HIGHMEM enabled in your kernel config? video1394 was recently
fixed; older versions wouldn't work with HIGHMEM.

Regards,
Dan



