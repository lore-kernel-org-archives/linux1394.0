From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Which functions to use for iso transfers?
Message-ID: <20040426143921.A23143@morpheus>
References: <20040424230638.65552.qmail@web40912.mail.yahoo.com> <408D2D48.6070104@key.net>
Mime-Version: 1.0
In-Reply-To: <408D2D48.6070104@key.net>; from tgriggs@key.net on Mon, Apr 26, 2004 at 08:39:52AM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 11:40:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Hi Anders - To confirm Travis' reply, you want the (B) API
(raw1394_iso_*). set_iso_handler/start_iso_rcv are for backwards
compatibility only.

> > "Inappropriate ioctl for device" as does
> > raw1394_iso_recv_start() if I ignore the former error
> > and continue.

I believe Linux 2.4.20 predates the new isochronous API. That error
sounds like your kernel lacks the iso implementation. Try 2.4.26.

Regards,
Dan



