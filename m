From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: missing delay during driver initialization
Message-ID: <20030423130049.A5357@morpheus>
References: <20030423162520.GB18353@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030423162520.GB18353@suse.de>; from olh@suse.de on Wed, Apr 23, 2003 at 06:25:20PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 23 10:01:23 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

* Olaf Hering (olh@suse.de) wrote:
> is there a good technical reason why root filesystem on Firewire is not
> supported? the ohci1394 returns control much too early, that means sbp2
> can jump in while the init (or whatever happens there in the background)
> is still in progress. Login fails and there is no drive.

I'm not an expert on sbp2, but I would guess that it might need to
wait for a bus reset or two before the drives are fully
initialized. The ohci card comes up immediately and synchronously, but
bus reset processing is handled asynchronously (in interrupt or a
kernel thread) by nodemgr. The solution might be to add some
functionality to wait synchronously for the drive to appear...

Regards,
Dan



