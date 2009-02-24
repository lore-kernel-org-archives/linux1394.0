Message-ID: <49A4389A.4090208@s5r6.in-berlin.de>
Date: Tue, 24 Feb 2009 19:12:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] fw_send_stream_packet
References: <20090217171412.GB8496@redhat.com>
In-Reply-To: <20090217171412.GB8496@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote on 2009-02-17:
>  drivers/firewire/fw-cdev.c        |   31 +++++++++++++++++++++++++++++++
>  drivers/firewire/fw-ohci.c        |   22 ++++++++++++++++++++--
>  drivers/firewire/fw-transaction.c |   30 ++++++++++++++++++++++++++++++
>  drivers/firewire/fw-transaction.h |    6 ++++++
>  include/linux/firewire-cdev.h     |   28 ++++++++++++++++++++++++++++
>  5 files changed, 115 insertions(+), 2 deletions(-)
> 
> --
> 
> Allow userspace and other firewire drivers (fw-ipv4 I'm looking at
> you!) to send Asynchronous Transmit Streams as described in 7.8.3 of
> release 1.1 of the 1394 Open Host Controller Interface Specification.
> 
> Signed-off-by: Jay Fenlason <fenlason@redhat.com>

Looks good to me.  But I plan to write a follow-up patch (perhaps next
weekend) which adds emission of an fw_cdev_event_response to the
userspace interface, so that this behaves just like the two outbound
transaction ioctls.  This will expose the property of asynchronous
streams to userspace drivers that they follow the normal asynchronous
arbitration.

Unless you all here on the list talk me out of it because asynchronous
streams also have properties of isochronous streams:  No best effort is
made for delivery; whether they are delivered at all is actually
unknown.  But our API does at least proved IT xmit event notification
via fw_cdev_event_iso_interrupt hence there should presumably also be an
async stream packet xmit event notification of some kind.


PS, Jay, the normal style of patch postings is:

    RFC 2822 like headers, including on-line title

    Rest of the changelog including sign-offs

    ---  (delimiter line)

    diffstat, handling advice...

    diff

It doesn't matter a lot to me though because I currently slurp in
patches by quilt rather than git-am.  But if you are going to send
patches to other maintainers, they might expect you to be git-am friendly.
-- 
Stefan Richter
-=====-==--= --=- ==---
http://arcgraph.de/sr/



