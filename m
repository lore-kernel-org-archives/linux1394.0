From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: ia64
Message-ID: <20030729171517.A22657@morpheus>
References: <24089400.1059467424491.JavaMail.www@wwinf0501>
Mime-Version: 1.0
In-Reply-To: <24089400.1059467424491.JavaMail.www@wwinf0501>; from berlemont.hauw@wanadoo.fr on Tue, Jul 29, 2003 at 10:30:24AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 29 14:16:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexis BERLEMONT <berlemont.hauw@wanadoo.fr>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

* Alexis BERLEMONT (berlemont.hauw@wanadoo.fr) wrote:
>   /*raw1394_iso_write(handle, 4, 0, 0 , 1,
>   raw1394_set_iso_handler(handle, 2 , my_iso_handler);
>   raw1394_start_iso_rcv(handle, 2);

You are using the old/legacy isochronous API, which is not
well-supported. I suggest you try using the newer rawiso API. rawiso
should be 64-bit clean and fully supports PCI DMA mapping, which I
believe IA-64 requires.

Here are sample programs that use the rawiso API:
http://dcine.dyndns.org/stuff/ieee1394/dvin.c
http://dcine.dyndns.org/stuff/ieee1394/dvout.c

These programs send and receive DV streams, but it should be easy to
modify them for your purposes. (they have GPL license headers but I
hereby give you permission to do whatever you want with them).

Regards,
Dan



